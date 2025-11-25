import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_state.freezed.dart';

@freezed
class SignInState with _$SignInState {
  const factory SignInState({
    @Default(false) bool isLoading,
    @Default(true) bool isEmailValid,
    @Default(true) bool isPasswordValid,
    @Default('') String apiErrorMessage,
    @Default(false) bool isSuccess,
  }) = _SignInState;
}
