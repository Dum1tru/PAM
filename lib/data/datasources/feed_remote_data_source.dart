import 'dart:convert';
import 'package:http/http.dart' as http;
//facem cererea pentru http
abstract class FeedRemoteDataSource {
  Future<Map<String, dynamic>> getFeedJson();
  Future<Map<String, dynamic>> getCourseDetailJson(String courseId);
}

class FeedRemoteDataSourceImpl implements FeedRemoteDataSource {
  final http.Client client;

  FeedRemoteDataSourceImpl({http.Client? client})
      : client = client ?? http.Client();

  static const String _baseUrl = 'https://test-api-jlbn.onrender.com';

  @override
  Future<Map<String, dynamic>> getFeedJson() async {
    //trimite o cerere HTTP GET către server pentru a încărca datele
    final response = await client.get(Uri.parse('$_baseUrl/v1/feed'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load feed (${response.statusCode})');
    }

    return json.decode(response.body) as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getCourseDetailJson(String courseId) async {
    final response = await client.get(Uri.parse('$_baseUrl/v1/feed/details'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load course detail (${response.statusCode})');
    }

    return json.decode(response.body) as Map<String, dynamic>;
  }
}
