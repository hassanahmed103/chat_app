import 'dart:io';

import 'package:chat_app/core/app/constant/constants.dart';
import 'package:chat_app/core/app/error/failure.dart';
import 'package:chat_app/core/app/localization/locale_keys.dart';
import 'package:chat_app/features/auth/domain/model/user_model.dart';
import 'package:chat_app/features/auth/domain/repo/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

final authRepoProvider = Provider.autoDispose<AutoRepo>((ref) => UserDataSource());
class UserDataSource implements AutoRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _fireStorage = FirebaseStorage.instance;

  User? get _currentUser => _auth.currentUser;
  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _firestore.collection(Constants.userCollection).doc(uid);

  @override
  Future<Either<Failure, UserModel>> registerUser(UserModel user) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: user.email,
        password: user.password!,
      );
      final newUser = user.copyWith(id: credential.user!.uid);
      await _userDoc(newUser.id).set(newUser.toJson());
      return Right(newUser);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to register user $e'));
    }
  }

  @override
  Future<Either<Failure, UserModel>> loginUser(UserModel user) async {
    try {
      final credentials = await _auth.signInWithEmailAndPassword(
        email: user.email,
        password: user.password!,
      );

      final userDoc = await _firestore
          .collection(Constants.userCollection)
          .doc(credentials.user!.uid)
          .get();

      if (!userDoc.exists) return Left(Failure.custom(type: 'User data not found'));

      final userData = UserModel.fromJson({...userDoc.data()!, 'password': user.password});
      return Right(userData);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to login user $e'));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getCurrentUser() async {
    try {
      if (_currentUser == null) return Left(Failure.custom(type: 'No user is currently logged in'));
      final userDoc = await _userDoc(_currentUser!.uid).get();
      if (!userDoc.exists) return Left(Failure.custom(type: 'User data not found'));
      return Right(UserModel.fromJson(userDoc.data()!));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to get current user $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateProfile(UserModel user) async {
    try {
      if (_currentUser == null) return Left(Failure.custom(type: 'No user is currently logged in'));
      await _userDoc(_currentUser!.uid).update({
        'name': user.name,
        'email': user.email,
        'imageProfile': user.imageProfile,
      });

      if (_currentUser!.email != user.email) {
        await _currentUser!.verifyBeforeUpdateEmail(user.email);
      }
      await _currentUser!.updateDisplayName(user.name);
      return  Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to update profile: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updatePassword(String password) async {
    try {
      if (_currentUser == null) return Left(Failure.custom(type: 'User is not signed in'));
      await _currentUser!.updatePassword(password);
      return Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to update password $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to reset password $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateImageProfile(String imagePath) async {
    try {
      if (_currentUser == null) return Left(Failure.custom(type: 'No user is currently logged in'));
      String imageUrl;
      if (imagePath.startsWith('http')) {
        imageUrl = imagePath;
      } else {
        final file = File(imagePath);
        final ref = _fireStorage.ref().child(Constants.userProfile).child('${_currentUser!.uid}.jpg');
        final uploadTask = await ref.putFile(file);
        imageUrl = await uploadTask.ref.getDownloadURL();
      }
      await _userDoc(_currentUser!.uid).update({
        'imageProfile': imageUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await _currentUser!.updatePhotoURL(imageUrl);
      return const Right(unit);
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to update profile image $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteAccount() async {
    try {
      if (_currentUser == null) return Left(Failure.custom(type: 'No user is currently signed in'));
      final uid = _currentUser!.uid;
      // make error
      await _userDoc(uid).delete();
      await _fireStorage.ref().child(Constants.userProfile).child('${_currentUser!.uid}.jpg').delete();
      await _currentUser!.delete();
      return Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to delete account $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await Future.wait([
        _auth.signOut(),
        GoogleSignIn().signOut(),
      ]);
      return const Right(unit);
    } catch (e) {
      return Left(Failure.custom(type: 'Failed to sign out $e'));
    }
  }
  @override
  Future<Either<Failure, UserModel>> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        return Left(Failure.custom(type: LocaleKeys.googleSignInFailed.tr()));
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        return Left(Failure.custom(
          type: LocaleKeys.googleSignInFailed.tr(),
          statusMessage: LocaleKeys.googleSignInFailed.tr(),
        ));
      }

      final newUser = UserModel(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: firebaseUser.displayName ?? '',
        imageProfile: firebaseUser.photoURL ?? 'https://via.placeholder.com/150',
        password: '',
      );

      await _firestore.collection('users').doc(newUser.id).set({
        ...newUser.toJson()..remove('password'),
        'createdAt': FieldValue.serverTimestamp(),
      });

      return Right(newUser);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromFirebaseAuth(e));
    } on FirebaseException catch (e) {
      return Left(Failure.fromFirestore(e, customMessage: 'Failed to save user data'));
    } catch (e) {
      return Left(Failure.fromGoogleSignIn(e));
    }
  }
}
