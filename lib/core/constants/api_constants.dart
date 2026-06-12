class ApiConstants {
  // Base URL de Football-Data API v4
  static const String baseUrl = 'https://api.football-data.org/v4';

  // Coloca aquí tu API Key obtenida en Football-Data
  // Mejor práctica: mover esto a .env y NO dejarlo hardcodeado
  static const String apiKey = '	7e01fe8394d9495189f1f5da7949b70c';

  // Timeouts
  static const int connectTimeout = 10000;
  static const int receiveTimeout = 10000;

  // Código oficial de competición para FIFA World Cup
  // Football-Data usa códigos, no IDs numéricos como API-Sports
  static const String worldCupCode = 'WC';

  // Año objetivo
  static const int season = 2026;

  // Header requerido por Football-Data
  static const String authHeader = 'X-Auth-Token';
}