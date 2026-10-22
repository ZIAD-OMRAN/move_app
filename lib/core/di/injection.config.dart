// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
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
import 'package:move_app/features/auth/domain/usecases/Avatar_usecase.dart'
    as _i508;
import 'package:move_app/features/auth/domain/usecases/avatar_usecase.dart'
    as _i425;
import 'package:move_app/features/auth/domain/usecases/caching_user.dart'
    as _i1043;
import 'package:move_app/features/auth/domain/usecases/login_usecase.dart'
    as _i679;
import 'package:move_app/features/auth/domain/usecases/register_usecase.dart'
    as _i107;
import 'package:move_app/features/auth/presentation/cubit/auth_cubit.dart'
    as _i233;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i70.Authsource>(() => _i229.AuthService());
    gh.lazySingleton<_i312.Cachingsource>(() => _i312.CachingData());
    gh.factory<_i139.AuthContract>(
      () => _i469.AuthImplement(
        source: gh<_i70.Authsource>(),
        cache: gh<_i312.Cachingsource>(),
      ),
    );
    gh.factory<_i508.GenertaeAvatarUsecase>(
      () => _i508.GenertaeAvatarUsecase(contract: gh<_i139.AuthContract>()),
    );
    gh.factory<_i508.GetAvatarUsecase>(
      () => _i508.GetAvatarUsecase(contract: gh<_i139.AuthContract>()),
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
    gh.lazySingleton<_i233.AuthCubit>(
      () => _i233.AuthCubit(
        loginUsecase: gh<_i679.LoginUsecase>(),
        register: gh<_i107.RegisterUsecase>(),
        cachingUser: gh<_i1043.CachingUser>(),
        avatarUsecase: gh<_i425.GenertaeAvatarUsecase>(),
      ),
    );
    return this;
  }
}
