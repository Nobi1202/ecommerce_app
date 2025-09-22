import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/di/injector.dart';
import 'package:ecommerce_app/repositories/auth_repository.dart';
import 'package:ecommerce_app/screens/splash/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState());
  final AuthRepository _authRepository = getIt<AuthRepository>();
  final AppLogger _logger = getIt<AppLogger>();

  /// check if user is logged in through firebase
  Future<void> checkIfUserIsLoggedIn() async {
    try {
      emit(state.copyWith(isLoading: true));
      final isLoggedIn = await _authRepository.isUserLoggedIn();
      Future.delayed(const Duration(seconds: 2));
      if (isLoggedIn) {
        emit(state.copyWith(isSuccess: true));
      } else {
        emit(state.copyWith(isSuccess: false));
      }
    } catch (e, stackTrace) {
      emit(state.copyWith(apiErrorMessage: e.toString()));
      _logger.e(e.toString(), stackTrace: stackTrace);
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  void clearErrorMessage() {
    emit(state.copyWith(apiErrorMessage: ''));
  }
}
