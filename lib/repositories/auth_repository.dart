import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/services/remote/firebase_service.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class AuthRepository {
  final FirebaseService _firebaseService;
  final AppLogger _logger;

  AuthRepository(this._firebaseService, this._logger);

  /// create user with email and password
  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      await _firebaseService.createUserWithEmailAndPassword(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
    } catch (e, stackTrace) {
      _logger.e(
        'Error creating user with email and password',
        error: e,
        stackTrace: stackTrace,
        meta: {'email': email},
      );
      rethrow;
    }
  }

  /// sign in with email and password
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseService.signInWithEmailAndPassword(email, password);
    } catch (e, stackTrace) {
      _logger.e(
        'Error signing in with email and password',
        error: e,
        stackTrace: stackTrace,
        meta: {'email': email},
      );
      rethrow;
    }
  }

  /// check if user is logged in
  Future<bool> isUserLoggedIn() async {
    return _firebaseService.isUserLoggedIn();
  }
}
