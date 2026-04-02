// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:base_project/features/auth/presentation/cubit/auth_cubit.dart' as _i270;
import 'package:base_project/configuration.dart' as _i1006;
import 'package:base_project/features/core/presentation/utils/file_manager.dart'
    as _i301;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i270.AuthCubit>(() => _i270.AuthCubit());
    gh.lazySingleton<_i1006.Configuration>(() => _i1006.DevConfiguration());
    gh.singleton<_i301.FileManager>(
      () => _i301.FileManager(gh<_i1006.Configuration>()),
    );
    return this;
  }
}
