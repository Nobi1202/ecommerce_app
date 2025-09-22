import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/di/injector.dart';
import 'package:ecommerce_app/models/user_info_dto.dart';
import 'package:ecommerce_app/repositories/user_repository.dart';
import 'package:ecommerce_app/screens/setting/cubit/setting_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingCubit extends Cubit<SettingState> {
  SettingCubit() : super(const SettingState());

  final UserRepository _userRepository = getIt<UserRepository>();
  final AppLogger _logger = getIt<AppLogger>();

  Future<void> getUserInfo() async {
    try {
      emit(state.copyWith(isLoading: true));
      final userInfo = await _userRepository.getUserInfo();
      emit(state.copyWith(userInfo: userInfo));
    } catch (e, stackTrace) {
      emit(state.copyWith(apiErrorMessage: e.toString()));
      _logger.e(e.toString(), stackTrace: stackTrace);
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> updateUserInfo(UserInfoDto userInfo) async {
    try {
      emit(state.copyWith(isLoading: true));
      await _userRepository.updateUserInfo(userInfo);
      emit(state.copyWith(userInfo: userInfo));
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
