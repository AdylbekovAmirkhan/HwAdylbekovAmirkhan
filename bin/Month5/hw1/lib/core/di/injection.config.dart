// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hw1/auth/data/data_source/auth_remote_data_source.dart'
    as _i988;
import 'package:hw1/auth/data/data_source/impl/auth_remote_data_source_impl.dart'
    as _i286;
import 'package:hw1/auth/data/repo_impl/auth_repo_impl.dart' as _i635;
import 'package:hw1/auth/domain/repo/auth_repo.dart' as _i339;
import 'package:hw1/auth/domain/usecase/login_use_case.dart' as _i828;
import 'package:hw1/auth/ui/bloc/auth_bloc.dart' as _i1069;
import 'package:hw1/core/di/register_module.dart' as _i467;
import 'package:hw1/core/di/services/firebase_push_service.dart' as _i812;
import 'package:hw1/core/di/services/local_storage_service.dart' as _i121;
import 'package:hw1/core/di/services/secure_storage_service.dart' as _i435;
import 'package:hw1/news/data/data_source/remote/api/impl/news_remote_data_source_impl.dart'
    as _i125;
import 'package:hw1/news/data/data_source/remote/api/news_remote_data_source.dart'
    as _i220;
import 'package:hw1/news/data/repo_impl/news_repo_impl.dart' as _i672;
import 'package:hw1/news/domain/repo/news_repo.dart' as _i951;
import 'package:hw1/news/domain/usecase/get_news_articles_use_case.dart'
    as _i749;
import 'package:hw1/news/ui/bloc/news_bloc.dart' as _i123;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i812.FirebasePushService>(
      () => _i812.FirebasePushService(),
    );
    gh.lazySingleton<_i121.LocalStorageService>(
      () => _i121.LocalStorageService(prefs: gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i220.NewsRemoteDataSource>(
      () => _i125.NewsRemoteDataSourceImpl(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i435.SecureStorageService>(
      () =>
          _i435.SecureStorageService(storage: gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i988.AuthRemoteDataSource>(
      () => _i286.AuthRemoteDataSourceImpl(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i951.NewsRepo>(
      () => _i672.NewsRepoImpl(dataSource: gh<_i220.NewsRemoteDataSource>()),
    );
    gh.lazySingleton<_i339.AuthRepo>(
      () => _i635.AuthRepoImpl(dataSource: gh<_i988.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i828.LoginUseCase>(
      () => _i828.LoginUseCase(
        repo: gh<_i339.AuthRepo>(),
        secureStorage: gh<_i435.SecureStorageService>(),
        localStorage: gh<_i121.LocalStorageService>(),
      ),
    );
    gh.factory<_i1069.AuthBloc>(
      () => _i1069.AuthBloc(loginUseCase: gh<_i828.LoginUseCase>()),
    );
    gh.lazySingleton<_i749.GetNewsArticlesUseCase>(
      () => _i749.GetNewsArticlesUseCase(repo: gh<_i951.NewsRepo>()),
    );
    gh.factory<_i123.NewsBloc>(
      () => _i123.NewsBloc(
        getNewsArticlesUseCase: gh<_i749.GetNewsArticlesUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i467.RegisterModule {}
