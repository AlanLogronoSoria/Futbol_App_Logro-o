import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../errors/exceptions.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
        headers: {
          'X-Auth-Token': ApiConstants.apiKey,
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          return handler.next(e);
        },
      ),
    );
  }

  Future<Response> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await dio.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw TimeoutException(message: 'Connection Timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException(message: 'Error de conexión');
      } else if (e.response != null) {
        // Manejo de errores específicos de football-data.org
        final statusCode = e.response?.statusCode;
        String errorMessage = 'API error';
        if (statusCode == 400) {
          errorMessage = e.response?.data['message'] ?? 'Bad Request';
        } else if (statusCode == 401 || statusCode == 403) {
          errorMessage = e.response?.data['message'] ?? 'Unauthorized / Forbidden';
        } else if (statusCode == 429) {
          errorMessage = e.response?.data['message'] ?? 'Rate limit exceeded';
        } else if (statusCode == 404) {
          errorMessage = e.response?.data['message'] ?? 'Not Found';
        }
        
        throw ServerException(message: errorMessage);
      } else {
        throw ServerException(message: 'Unexpected Error');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
