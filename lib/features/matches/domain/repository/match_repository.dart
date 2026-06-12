import '../entities/match_entity.dart';

abstract class MatchRepository {
  Future<List<MatchEntity>> getMatchesByDate(DateTime date);
}
