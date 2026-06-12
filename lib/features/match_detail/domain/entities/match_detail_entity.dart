class MatchDetailEntity {
  final int id;
  final String homeTeamName;
  final String homeTeamLogo;
  final String awayTeamName;
  final String awayTeamLogo;
  final int? homeScore;
  final int? awayScore;
  final String status;
  final DateTime date;
  final String stadium;
  final String stage;
  final String? group;

  MatchDetailEntity({
    required this.id,
    required this.homeTeamName,
    required this.homeTeamLogo,
    required this.awayTeamName,
    required this.awayTeamLogo,
    this.homeScore,
    this.awayScore,
    required this.status,
    required this.date,
    required this.stadium,
    required this.stage,
    this.group,
  });
}
