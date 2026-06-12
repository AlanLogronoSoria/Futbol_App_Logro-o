import '../../domain/entities/match_entity.dart';

class MatchModel extends MatchEntity {
  MatchModel({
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
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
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
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'homeTeam': {'shortName': homeTeamName, 'crest': homeTeamLogo},
      'awayTeam': {'shortName': awayTeamName, 'crest': awayTeamLogo},
      'score': {'fullTime': {'home': homeScore, 'away': awayScore}},
      'status': status,
      'utcDate': date.toIso8601String(),
      'venue': stadium,
      'stage': stage,
    };
  }
}
