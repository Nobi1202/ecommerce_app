import 'package:ecommerce_app/models/user_info_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'setting_state.freezed.dart';

@freezed
class SettingState with _$SettingState {
  const factory SettingState({
    @Default(false) bool isLoading,
    @Default('') String apiErrorMessage,
    @Default(null) UserInfoDto? userInfo,
  }) = _SettingState;
}
