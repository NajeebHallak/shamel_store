import 'package:al_attrash/core/services/api_server.dart' show ApiServer;
import 'package:al_attrash/features/auth/data/repository/auth_repo_impl.dart'
    show AuthRepoImpl;
import 'package:al_attrash/features/favorites/data/repository/favorites_repoImpl.dart';
import 'package:al_attrash/features/store/data/repository/store_repo_impl.dart/store_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void serverLacator() {
  getIt.registerSingleton<ApiServer>(ApiServer(dio: Dio()));
  getIt.registerSingleton<StoreRepoImpl>(StoreRepoImpl(getIt.get<ApiServer>()));
  getIt.registerSingleton<AuthRepoImpl>(AuthRepoImpl(getIt.get<ApiServer>()));
  getIt.registerSingleton(FavoritesRepoImpl(getIt.get<ApiServer>()));
}
