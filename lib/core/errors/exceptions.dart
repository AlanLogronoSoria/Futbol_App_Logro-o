class ServerException implements Exception {
  final String message;
  ServerException({this.message = 'Server Error occurred'});

  @override
  String toString() => message; 
}

class NetworkException implements Exception {
  final String message;
  NetworkException({this.message = 'No Internet Connection'});

  @override
  String toString() => message; 
}

class TimeoutException implements Exception {
  final String message;
  TimeoutException({this.message = 'Connection Timeout'});

  @override
  String toString() => message; 
}