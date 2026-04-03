import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:kemetvision/core/services/api_service.dart';
import 'package:kemetvision/core/services/location_permission_service.dart';
import 'package:kemetvision/features/DiscoverPage/data/dataSource/DiscoverRemoteDataSource.dart';
import 'package:kemetvision/features/DiscoverPage/data/dataSource/DiscoverLocalDataSource.dart';
import 'package:kemetvision/features/DiscoverPage/data/repos/discover_repo_impl.dart';
import 'package:kemetvision/features/Home/data/dataSource/HomeRemoteDataSorce.dart';
import 'package:kemetvision/features/Home/data/repositories/home_repo_impl.dart';
import 'package:kemetvision/features/Home/domain/repositories/home_repo.dart';
import 'package:kemetvision/features/Mapping/data/dataSource/MappingRemoteDataSource.dart';
import 'package:kemetvision/features/Mapping/data/repos/Mapping_repo_impl.dart';
import 'package:kemetvision/features/Mapping/domain/repos/Mapping_Repo.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/MappingSitesCubit/MappingSites_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_location_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/nearestPlaceCubit/nearest_place_cubit.dart';
import 'package:kemetvision/features/search/data/datasource/SearchLocalDataSource.dart';
import 'package:kemetvision/features/search/data/datasource/SearchRemoteDataSource.dart';
import 'package:kemetvision/features/search/data/repositories/Search_repo_impl.dart';

import 'package:kemetvision/features/Chat/data/dataSource/ChatRemoteDataSource.dart';
import 'package:kemetvision/features/Chat/data/repositories/chat_repo_impl.dart';
import 'package:kemetvision/features/Chat/domain/repos/chat_repo.dart';
import 'package:kemetvision/features/Chat/presentation/cubit/chat_cubit.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
  // Dio
  sl.registerLazySingleton<Dio>(() => Dio());

  // ApiService
  sl.registerLazySingleton<ApiService>(() => ApiService(sl<Dio>()));

  // Home Data Source
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl<ApiService>()),
  );

  // Home Repo
  sl.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(
      homeRemoteDataSource: sl<HomeRemoteDataSource>(),
    ),
  );

  // Search Data Source   )
  sl.registerLazySingleton<Searchremotedatasource>(
    () => SearchRemoteDataSourceImpl(sl<ApiService>()),
  );

   
  // 🔹 Local History
  sl.registerLazySingleton<SearchHistoryLocalDataSource>(
    () => SearchHistoryLocalDataSourceImpl(),
  );

  // Repo (Remote + Local)
  sl.registerLazySingleton<SearchRepo>(
    () => SearchRepoImpl(
      searchremotedatasource: sl<Searchremotedatasource>(),
      historyLocalDataSource: sl<SearchHistoryLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<DiscoverRemotedatasource>(
    () => DiscoverRemotedatasourceImpl(
      apiService: sl<ApiService>(),
    ),
  );

  sl.registerLazySingleton<DiscoverLocalDataSource>(
    () => DiscoverLocalDataSourceImpl(),
  );

sl.registerLazySingleton<DiscoverRepoImpl>(
  () => DiscoverRepoImpl(
    discoverRemotedatasource: sl<DiscoverRemotedatasource>(),
    discoverLocalDataSource: sl<DiscoverLocalDataSource>(),
  ),
);

  // Mapping
  sl.registerLazySingleton<MappingRemoteDataSource>(
    () => MappingRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<MappingRepo>(
    () => MappingRepoImpl(
      mappingRemoteDataSource: sl(),
    ),
  );
  sl.registerFactory<MappingSitesCubit>(
  () => MappingSitesCubit(sl<MappingRepo>()),
);

sl.registerLazySingleton<LocationPermissionService>(
  () => LocationPermissionService(),
);

sl.registerFactory<UserLocationCubit>(
  () => UserLocationCubit(
    sl<LocationPermissionService>(),
  ),
);

sl.registerFactory<NearestPlaceCubit>(
  () => NearestPlaceCubit(
    sl<MappingRepo>(),
  ),
);



// --- CHAT FEATURE ---
sl.registerLazySingleton<ChatRemoteDataSource>(
  () => ChatRemoteDataSourceImpl(sl<ApiService>()),
);

sl.registerLazySingleton<ChatRepo>(
  () => ChatRepoImpl(remoteDataSource: sl<ChatRemoteDataSource>()),
);

sl.registerFactory<ChatCubit>(
  () => ChatCubit(chatRepo: sl<ChatRepo>()),
);

}



/* for more features:
void setupServiceLocator() {
  // Feature 1 - Home
  sl.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<HomeRepo>(() => HomeRepoImpl(homeRemoteDataSource: sl()));

  // Feature 2 - Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(authRemoteDataSource: sl()));

  // Feature 3 - Profile
  sl.registerLazySingleton<ProfileRemoteDataSource>(() => ProfileRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ProfileRepo>(() => ProfileRepoImpl(sl()));
}

*/ 