import '../../domain/entities/match_detail_entity.dart';

class MatchDetailModel extends MatchDetailEntity {
  MatchDetailModel({
    required super.id,
    required super.homeTeamName,
    required super.homeTeamLogo,
    required super.awayTeamName,
    required super.awayTeamLogo,
    super.homeScore,
    super.awayScore,
    required super.status,
    required super.date,
    required super.stadium,
    required super.stage,
    super.group,
  });

  factory MatchDetailModel.fromJson(Map<String, dynamic> json) {
    return MatchDetailModel(
      id: json['id'],
      homeTeamName: json['homeTeam']?['shortName'] ?? json['homeTeam']?['name'] ?? 'Home Team',
      homeTeamLogo: json['homeTeam']?['crest'] ?? '',
      awayTeamName: json['awayTeam']?['shortName'] ?? json['awayTeam']?['name'] ?? 'Away Team',
      awayTeamLogo: json['awayTeam']?['crest'] ?? '',
      homeScore: json['score']?['fullTime']?['home'],
      awayScore: json['score']?['fullTime']?['away'],
      status: json['status'] ?? 'SCHEDULED',
      date: DateTime.parse(json['utcDate']),
      stadium: json['venue'] ?? 'Por definir',
      stage: json['stage'] ?? 'Fase de grupos',
      group: json['group'],
    );
  }
}
