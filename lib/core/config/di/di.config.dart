// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../../features/auth/data/data_sources/remote/auth_remote_data_sources.dart'
    as _i479;
import '../../../features/auth/data/data_sources/remote/impl/auth_remote_data_sources_impl.dart'
    as _i852;
import '../../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i365;
import '../../../features/auth/domain/repositories/auth_repository.dart'
    as _i234;
import '../../../features/auth/domain/use_cases/login_use_case.dart' as _i933;
import '../../../features/auth/domain/use_cases/login_with_google_use_case.dart'
    as _i924;
import '../../../features/auth/domain/use_cases/register_use_case.dart' as _i99;
import '../../../features/auth/presentation/login/viewModel/login_cubit.dart'
    as _i868;
import '../../../features/auth/presentation/register/viewModel/register_view_model.dart'
    as _i968;
import '../../../features/events/data/data_sources/remote/events_remote_data_sources.dart'
    as _i1058;
import '../../../features/events/data/data_sources/remote/impl/events_remote_data_sources_impl.dart'
    as _i923;
import '../../../features/events/data/repositories/events_repository_impl.dart'
    as _i1050;
import '../../../features/events/domain/repositories/events_repository.dart'
    as _i150;
import '../../../features/events/domain/use_cases/add_event_use_case.dart'
    as _i799;
import '../../../features/events/domain/use_cases/delete_event_use_case.dart'
    as _i947;
import '../../../features/events/domain/use_cases/get_events_use_case.dart'
    as _i935;
import '../../../features/events/domain/use_cases/update_event_use_case.dart'
    as _i746;
import '../../../features/events/presentation/create_event/viewModel/create_event_view_model.dart'
    as _i727;
import '../../utils/firebase_service.dart' as _i547;
import '../../utils/firebase_utils.dart' as _i995;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i995.FireBaseUtils>(() => _i995.FireBaseUtils());
    gh.factory<_i547.FirebaseService>(() => _i547.FirebaseService.new());
    gh.factory<_i1058.EventsRemoteDataSources>(
      () => _i923.EventsRemoteDataSourcesImpl(
        firebaseService: gh<_i547.FirebaseService>(),
      ),
    );
    gh.factory<_i479.AuthRemoteDataSources>(
      () => _i852.AuthRemoteDataSourcesImpl(
        firebaseService: gh<_i547.FirebaseService>(),
      ),
    );
    gh.factory<_i150.EventsRepository>(
      () => _i1050.EventsRepositoryImpl(
        remoteDataSources: gh<_i1058.EventsRemoteDataSources>(),
      ),
    );
    gh.factory<_i234.AuthRepository>(
      () => _i365.AuthRepositoryImpl(
        remoteDataSources: gh<_i479.AuthRemoteDataSources>(),
      ),
    );
    gh.factory<_i799.AddEventUseCase>(
      () =>
          _i799.AddEventUseCase(eventsRepository: gh<_i150.EventsRepository>()),
    );
    gh.factory<_i947.DeleteEventUseCase>(
      () => _i947.DeleteEventUseCase(
        eventsRepository: gh<_i150.EventsRepository>(),
      ),
    );
    gh.factory<_i935.GetEventsUseCase>(
      () => _i935.GetEventsUseCase(
        eventsRepository: gh<_i150.EventsRepository>(),
      ),
    );
    gh.factory<_i746.UpdateEventUseCase>(
      () => _i746.UpdateEventUseCase(
        eventsRepository: gh<_i150.EventsRepository>(),
      ),
    );
    gh.factory<_i727.CreateEventViewModel>(
      () => _i727.CreateEventViewModel(
        addEventUseCase: gh<_i799.AddEventUseCase>(),
      ),
    );
    gh.factory<_i933.LoginUseCase>(
      () => _i933.LoginUseCase(authRepository: gh<_i234.AuthRepository>()),
    );
    gh.factory<_i924.LoginWithGoogleUseCase>(
      () => _i924.LoginWithGoogleUseCase(
        authRepository: gh<_i234.AuthRepository>(),
      ),
    );
    gh.factory<_i99.RegisterUseCase>(
      () => _i99.RegisterUseCase(authRepository: gh<_i234.AuthRepository>()),
    );
    gh.factory<_i868.LoginCubit>(
      () => _i868.LoginCubit(
        loginUseCase: gh<_i933.LoginUseCase>(),
        loginWithGoogleUseCase: gh<_i924.LoginWithGoogleUseCase>(),
      ),
    );
    gh.factory<_i968.RegisterViewModel>(
      () =>
          _i968.RegisterViewModel(registerUseCase: gh<_i99.RegisterUseCase>()),
    );
    return this;
  }
}
