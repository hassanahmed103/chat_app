import 'package:chat_app/core/app/error/failure.dart';
import 'package:chat_app/features/auth/domain/model/user_model.dart';
import 'package:dartz/dartz.dart';


abstract class AutoRepo {
  Future<Either<Failure, UserModel>> registerUser(UserModel user);
  Future<Either<Failure, UserModel>> loginUser(UserModel user);
  Future<Either<Failure, UserModel>> getCurrentUser();
  Future<Either<Failure, Unit>> signOut();
  Future<Either<Failure, Unit>> updateProfile(UserModel user);
  Future<Either<Failure, Unit>> updatePassword(String password);
  Future<Either<Failure, Unit>> updateImageProfile(String imageProfile);
  Future<Either<Failure, Unit>> deleteAccount();
  Future<Either<Failure, Unit>> resetPassword(String email);
  Future<Either<Failure, UserModel>> signInWithGoogle();
}