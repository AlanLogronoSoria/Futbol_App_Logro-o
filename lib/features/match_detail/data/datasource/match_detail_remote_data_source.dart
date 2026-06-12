import '../../../../core/network/dio_client.dart';
import '../models/match_detail_model.dart';
import '../../../../core/errors/exceptions.dart';

abstract class MatchDetailRemoteDataSource {
  Future<MatchDetailModel> getMatchDetail(int id);
}

class MatchDetailRemoteDataSourceImpl implements MatchDetailRemoteDataSource {
  final DioClient dioClient;

  MatchDetailRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<MatchDetailModel> getMatchDetail(int id) async {
    try {
      final response = await dioClient.get('/matches/$id');

      if (response.statusCode == 200) {
        final matchData = response.data;
        if (matchData is Map<String, dynamic> && matchData['id'] != null) {
          return MatchDetailModel.fromJson(matchData);
        } else {
          throw ServerException(message: 'Match not found');
        }
      } else {
        throw ServerException(message: 'Error fetching match detail');
      }
    } catch (e) {
      if (e is ServerException || e is NetworkException || e is TimeoutException) {
        rethrow;
      }
      throw ServerException(message: e.toString());
    }
  }
}
