// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:ecommerce_app/core/logging/app_logger.dart' as _i591;
import 'package:ecommerce_app/core/logging/console_app_logger.dart' as _i122;
import 'package:ecommerce_app/di/third_party_module.dart' as _i980;
import 'package:ecommerce_app/repositories/auth_repository.dart' as _i259;
import 'package:ecommerce_app/repositories/user_repository.dart' as _i376;
import 'package:ecommerce_app/services/local/local_storage.dart' as _i351;
import 'package:ecommerce_app/services/remote/firebase_service.dart' as _i756;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final thirdPartyModule = _$ThirdPartyModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => thirdPartyModule.sharedPreferences(),
      preResolve: true,
    );
    gh.factory<_i558.FlutterSecureStorage>(
      () => thirdPartyModule.secureStorage(),
    );
    gh.lazySingleton<_i59.FirebaseAuth>(() => thirdPartyModule.auth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => thirdPartyModule.firestore);
    gh.lazySingleton<_i591.AppLogger>(() => _i122.ConsoleAppLogger());
    gh.singleton<_i351.SecureStorage>(
      () => _i351.SecureStorage(
        gh<_i558.FlutterSecureStorage>(),
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i756.FirebaseService>(
      () => _i756.FirebaseService(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
        gh<_i591.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i259.AuthRepository>(
      () => _i259.AuthRepository(
        gh<_i756.FirebaseService>(),
        gh<_i591.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i376.UserRepository>(
      () => _i376.UserRepository(
        gh<_i756.FirebaseService>(),
        gh<_i591.AppLogger>(),
      ),
    );
    return this;
  }
}

class _$ThirdPartyModule extends _i980.ThirdPartyModule {}
