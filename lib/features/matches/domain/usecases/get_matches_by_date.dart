import '../entities/match_entity.dart';
import '../repository/match_repository.dart';

class GetMatchesByDateUseCase {
  final MatchRepository repository;

  GetMatchesByDateUseCase(this.repository);

  Future<List<MatchEntity>> call(DateTime date) {
    return repository.getMatchesByDate(date);
  }
}
