import 'package:chat_app/core/app/error/failure.dart';
import 'package:chat_app/features/auth/data/user_datasource.dart';
import 'package:chat_app/features/auth/domain/model/user_model.dart';
import 'package:chat_app/features/auth/domain/repo/user_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider = AsyncNotifierProvider<AuthController, UserModel?>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<UserModel?> {
  late final AutoRepo _authRepo;

  @override
  Future<UserModel?> build() async {
    _authRepo = ref.read(authRepoProvider);
    final result = await _authRepo.getCurrentUser();
    return result.fold((failure) {
      state = AsyncError(failure, StackTrace.current);
      return null;
    }, (user) => user);
  }

  Future<Either<Failure, UserModel>> registerUser(UserModel user) async {
    state = const AsyncLoading();
    final result = await _authRepo.registerUser(user);
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (user) => state = AsyncData(user),
    );
    return result;
  }

  Future<Either<Failure, UserModel>> loginUser(UserModel user) async {
    state = const AsyncLoading();
    final result = await _authRepo.loginUser(user);
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (user) => state = AsyncData(user),
    );
    return result;
  }

  Future<Either<Failure, Unit>> updateProfile(UserModel user) async {
    state = const AsyncLoading();
    final result = await _authRepo.updateProfile(user);
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (_) => state = AsyncData(user),
    );
    return result;
  }

  Future<Either<Failure, Unit>> updatePassword(String password) async {
    final result = await _authRepo.updatePassword(password);
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (_) {});
    return result;
  }

  Future<Either<Failure, Unit>> resetPassword(String email) async {
    final result = await _authRepo.resetPassword(email);
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (_) {});
    return result;
  }

  Future<Either<Failure, Unit>> updateImage(String imagePath) async {
    state = const AsyncLoading();
    final result = await _authRepo.updateImageProfile(imagePath);
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (_) => state = AsyncData(state.value),
    );
    return result;
  }

  Future<Either<Failure, Unit>> deleteAccount() async {
    state = const AsyncLoading();
    final result = await _authRepo.deleteAccount();
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (_) => state = const AsyncData(null),
    );
    return result;
  }

  Future<Either<Failure, Unit>> signOut() async {
    state = const AsyncLoading();
    final result = await _authRepo.signOut();
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (_) => state = const AsyncData(null),
    );
    return result;
  }

  Future<Either<Failure, UserModel>> signInWithGoogle() async {
    state = AsyncLoading();
    final result = await _authRepo.signInWithGoogle();
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (user) => state = AsyncData(user),
    );
    return result;
  }

}
