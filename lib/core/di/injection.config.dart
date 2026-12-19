// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:move_app/core/di/register_module.dart' as _i667;
import 'package:move_app/features/auth/data/datasources/auth_service.dart'
    as _i229;
import 'package:move_app/features/auth/data/datasources/auth_source.dart'
    as _i70;
import 'package:move_app/features/auth/data/localData/caching_data.dart'
    as _i312;
import 'package:move_app/features/auth/data/repositories/auth_implement.dart'
    as _i469;
import 'package:move_app/features/auth/domain/repositories/auth_contrandt.dart'
    as _i139;
import 'package:move_app/features/auth/domain/usecases/avatar_usecase.dart'
    as _i425;
import 'package:move_app/features/auth/domain/usecases/caching_user.dart'
    as _i1043;
import 'package:move_app/features/auth/domain/usecases/googl_sing.dart'
    as _i400;
import 'package:move_app/features/auth/domain/usecases/login_usecase.dart'
    as _i679;
import 'package:move_app/features/auth/domain/usecases/register_usecase.dart'
    as _i107;
import 'package:move_app/features/auth/presentation/cubit/auth_cubit.dart'
    as _i233;
import 'package:move_app/features/home/data/datasources/movie_remot_data.dart'
    as _i348;
import 'package:move_app/features/home/data/repositories/home_implement.dart'
    as _i825;
import 'package:move_app/features/home/domain/repositories/home_repo.dart'
    as _i872;
import 'package:move_app/features/home/domain/usecases/home_page_movie.dart'
    as _i313;
import 'package:move_app/features/home/presentation/cubit/home_cubit.dart'
    as _i380;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i70.Authsource>(() => _i229.AuthService());
    gh.lazySingleton<_i312.Cachingsource>(() => _i312.CachingData());
    gh.lazySingleton<_i348.MovieRemotData>(
      () => _i348.MovieRemotImplemnt(dio: gh<_i361.Dio>()),
    );
    gh.factory<_i139.AuthContract>(
      () => _i469.AuthImplement(
        source: gh<_i70.Authsource>(),
        cache: gh<_i312.Cachingsource>(),
      ),
    );
    gh.lazySingleton<_i872.HomeRepo>(
      () => _i825.Repoimplement(remotData: gh<_i348.MovieRemotData>()),
    );
    gh.factory<_i425.GenertaeAvatarUsecase>(
      () => _i425.GenertaeAvatarUsecase(contract: gh<_i139.AuthContract>()),
    );
    gh.factory<_i425.GetAvatarUsecase>(
      () => _i425.GetAvatarUsecase(contract: gh<_i139.AuthContract>()),
    );
    gh.factory<_i1043.CachingUser>(
      () => _i1043.CachingUser(contract: gh<_i139.AuthContract>()),
    );
    gh.factory<_i679.LoginUsecase>(
      () => _i679.LoginUsecase(contract: gh<_i139.AuthContract>()),
    );
    gh.factory<_i107.RegisterUsecase>(
      () => _i107.RegisterUsecase(contract: gh<_i139.AuthContract>()),
    );
    gh.factory<_i400.GooglSing>(
      () => _i400.GooglSing(authContract: gh<_i139.AuthContract>()),
    );
    gh.lazySingleton<_i233.AuthCubit>(
      () => _i233.AuthCubit(
        loginUsecase: gh<_i679.LoginUsecase>(),
        register: gh<_i107.RegisterUsecase>(),
        cachingUser: gh<_i1043.CachingUser>(),
        avatarUsecase: gh<_i425.GenertaeAvatarUsecase>(),
        googlSing: gh<_i400.GooglSing>(),
      ),
    );
    gh.factory<_i313.MovieUseCase>(
      () => _i313.MovieUseCase(gh<_i872.HomeRepo>()),
    );
    gh.factory<_i380.HomeCubit>(
      () => _i380.HomeCubit(useCase: gh<_i313.MovieUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i667.RegisterModule {}
