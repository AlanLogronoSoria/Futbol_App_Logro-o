import '../entities/match_detail_entity.dart';
import '../repository/match_detail_repository.dart';

class GetMatchDetailUseCase {
  final MatchDetailRepository repository;

  GetMatchDetailUseCase(this.repository);

  Future<MatchDetailEntity> call(int id) {
    return repository.getMatchDetail(id);
  }
}
