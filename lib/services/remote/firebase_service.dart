import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/core/logging/app_logger.dart';
import 'package:ecommerce_app/models/user_info_dto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class FirebaseService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final AppLogger _logger;

  FirebaseService(this._auth, this._firestore, this._logger);

  /// create user with email and password
  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final user = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await _firestore.collection('users').doc(user.user?.uid).set({
        'uid': user.user?.uid,
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
        'createdAt': DateTime.now(),
      });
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
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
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
    return _auth.currentUser != null;
  }

  /// get user info
  Future<UserInfoDto> getUserInfo() async {
    try {
      return _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .get()
          .then((value) => UserInfoDto.fromJson(value.data() ?? {}));
    } catch (e, stackTrace) {
      _logger.e('Error getting user info', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// update user info
  Future<void> updateUserInfo(UserInfoDto userInfo) async {
    try {
      await _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .update(userInfo.toJson());
    } catch (e, stackTrace) {
      _logger.e('Error updating user info', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
