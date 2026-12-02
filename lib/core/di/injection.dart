import 'package:dio/dio.dart';
import 'package:fledge_flex/core/network/auth_interceptor.dart';
import 'package:fledge_flex/core/network/dio_client.dart';
import 'package:fledge_flex/core/storage/token_storage.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

/// Registers app-wide services. Cubits are not registered here: pages create
/// them with `BlocProvider(create: (_) => XCubit(getIt()))`.
void configureDependencies() {
  getIt
    ..registerLazySingleton(TokenStorage.new)
    ..registerLazySingleton(() => AuthInterceptor(storage: getIt()))
    ..registerLazySingleton<Dio>(() => createDio(authInterceptor: getIt()));

  // Feature repositories go below, one line each:
  getIt.registerLazySingleton(() => CharactersRepository(getIt()));
}
