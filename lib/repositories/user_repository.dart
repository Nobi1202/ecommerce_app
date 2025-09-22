import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/models/user_info_dto.dart';
import 'package:ecommerce_app/services/remote/firebase_service.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class UserRepository {
  final FirebaseService _firebaseService;
  final AppLogger _logger;

  UserRepository(this._firebaseService, this._logger);

  /// get user info
  Future<UserInfoDto> getUserInfo() async {
    try {
      return _firebaseService.getUserInfo();
    } catch (e, stackTrace) {
      _logger.e('Error getting user info', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// update user info
  Future<void> updateUserInfo(UserInfoDto userInfo) async {
    try {
      await _firebaseService.updateUserInfo(userInfo);
    } catch (e, stackTrace) {
      _logger.e('Error updating user info', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
