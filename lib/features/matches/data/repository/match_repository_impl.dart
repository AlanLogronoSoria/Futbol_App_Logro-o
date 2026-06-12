import '../../domain/entities/match_entity.dart';
import '../../domain/repository/match_repository.dart';
import '../datasource/match_remote_data_source.dart';


class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDataSource remoteDataSource;

  MatchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<MatchEntity>> getMatchesByDate(DateTime date) async {
    try {
      final models = await remoteDataSource.getMatchesByDate(date);
      return models; // Since MatchModel extends MatchEntity
    } catch (e) {
      rethrow; // Pass exceptions to UI layer where FutureBuilder will handle it
    }
  }
}
