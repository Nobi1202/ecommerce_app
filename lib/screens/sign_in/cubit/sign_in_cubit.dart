import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/di/injector.dart';
import 'package:ecommerce_app/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(const SignInState());

  final AuthRepository _authRepository = getIt<AuthRepository>();
  final AppLogger _logger = getIt<AppLogger>();

  void updateEmail(String email) {
    final isEmailValid = _isValidEmail(email);
    emit(state.copyWith(isEmailValid: isEmailValid));
  }

  void updatePassword(String password) {
    final isPasswordValid = password.length >= 6;
    emit(state.copyWith(isPasswordValid: isPasswordValid));
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (!state.isEmailValid || !state.isPasswordValid) {
      emit(
        state.copyWith(
          apiErrorMessage: 'Please enter valid email and password',
        ),
      );
      return;
    }

    try {
      emit(state.copyWith(isLoading: true));
      await _authRepository.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(state.copyWith(isSuccess: true));
    } catch (e, stackTrace) {
      emit(state.copyWith(apiErrorMessage: e.toString()));
      _logger.e(
        'Error signing in with email and password',
        error: e,
        stackTrace: stackTrace,
      );
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  void signInWithApple() {
    emit(state.copyWith(isLoading: true));
    // TODO: Implement Apple sign-in
  }

  void signInWithGoogle() {
    emit(state.copyWith(isLoading: true));
    // TODO: Implement Google sign-in
  }

  void signInWithFacebook() {
    emit(state.copyWith(isLoading: true));
    // TODO: Implement Facebook sign-in
  }

  void resetPassword() {
    // TODO: Implement password reset
  }

  void navigateToSignUp() {
    // TODO: Navigate to sign-up screen
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void clearErrorMessage() {
    emit(state.copyWith(apiErrorMessage: ''));
  }
}
