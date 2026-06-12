import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';
import 'features/matches/data/datasource/match_remote_data_source.dart';
import 'features/matches/data/repository/match_repository_impl.dart';
import 'features/matches/domain/repository/match_repository.dart';
import 'features/matches/domain/usecases/get_matches_by_date.dart';
import 'features/match_detail/data/datasource/match_detail_remote_data_source.dart';
import 'features/match_detail/data/repository/match_detail_repository_impl.dart';
import 'features/match_detail/domain/repository/match_detail_repository.dart';
import 'features/match_detail/domain/usecases/get_match_detail.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // Features - Matches
  sl.registerLazySingleton<MatchRemoteDataSource>(
    () => MatchRemoteDataSourceImpl(dioClient: sl()),
  );
  sl.registerLazySingleton<MatchRepository>(
    () => MatchRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetMatchesByDateUseCase(sl()));

  // Features - Match Detail
  sl.registerLazySingleton<MatchDetailRemoteDataSource>(
    () => MatchDetailRemoteDataSourceImpl(dioClient: sl()),
  );
  sl.registerLazySingleton<MatchDetailRepository>(
    () => MatchDetailRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetMatchDetailUseCase(sl()));
}
