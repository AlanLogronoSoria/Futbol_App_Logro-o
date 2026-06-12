import '../../domain/entities/match_detail_entity.dart';
import '../../domain/repository/match_detail_repository.dart';
import '../datasource/match_detail_remote_data_source.dart';

class MatchDetailRepositoryImpl implements MatchDetailRepository {
  final MatchDetailRemoteDataSource remoteDataSource;

  MatchDetailRepositoryImpl({required this.remoteDataSource});

  @override
  Future<MatchDetailEntity> getMatchDetail(int id) async {
    try {
      final model = await remoteDataSource.getMatchDetail(id);
      return model; // MatchDetailModel extends MatchDetailEntity
    } catch (e) {
      rethrow;
    }
  }
}
