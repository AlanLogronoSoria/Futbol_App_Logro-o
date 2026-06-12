import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/date_formatters.dart';
import '../models/match_model.dart';
import '../../../../core/errors/exceptions.dart';

abstract class MatchRemoteDataSource {
  Future<List<MatchModel>> getMatchesByDate(DateTime date);
}

class MatchRemoteDataSourceImpl implements MatchRemoteDataSource {
  final DioClient dioClient;

  MatchRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<MatchModel>> getMatchesByDate(DateTime date) async {
    final dateFrom = DateFormatters.formatToYMD(date);
    final dateTo = DateFormatters.formatToYMD(date.add(const Duration(days: 1)));
    
    try {
      final response = await dioClient.get(
        '/matches',
        queryParameters: {
          'dateFrom': dateFrom,
          'dateTo': dateTo,
        },
      );

      if (response.statusCode == 200) {
        final List data = response.data['matches'] ?? [];
        return data.map((json) => MatchModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Error fetching matches');
      }
    } catch (e) {
      if (e is ServerException || e is NetworkException || e is TimeoutException) {
        rethrow;
      }
      throw ServerException(message: e.toString());
    }
  }
}
