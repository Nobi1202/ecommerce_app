import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/di/injector.dart';
import 'package:ecommerce_app/repositories/auth_repository.dart';
import 'package:ecommerce_app/screens/create_account/cubit/create_account_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateAccountCubit extends Cubit<CreateAccountState> {
  CreateAccountCubit() : super(const CreateAccountState());

  final AuthRepository _authRepository = getIt<AuthRepository>();
  final AppLogger _logger = getIt<AppLogger>();

  Future<void> createAccount({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      emit(state.copyWith(isLoading: true));
      await _authRepository.createUserWithEmailAndPassword(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      emit(state.copyWith(isSuccess: true));
    } catch (e, stackTrace) {
      emit(state.copyWith(apiErrorMessage: e.toString()));
      _logger.e(e.toString(), stackTrace: stackTrace, meta: {'email': email});
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  void clearErrorMessage() {
    emit(state.copyWith(apiErrorMessage: ''));
  }
}
