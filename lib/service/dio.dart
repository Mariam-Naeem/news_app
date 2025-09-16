import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

class DioHelper {
  final dio = Dio(BaseOptions(baseUrl: "https://newsapi.org/v2/"));

  Future<Response?> getRequest({
    required String endpoint,
    required Map<String, dynamic> query,
  }) async {
    try {
      Response response = await dio.get(endpoint, queryParameters: query);
      return response;

    } catch (e) {}
  }
}
