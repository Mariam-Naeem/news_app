import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:news_udemy/models/topHeadLine_model.dart';
import 'package:news_udemy/service/api_endPoints.dart';
import 'package:news_udemy/service/dio.dart';
import 'package:news_udemy/styles/textStyle.dart';

class SearchResultService {
  getSearchResultService(String query) async {
    try {
      final Response = await DioHelper().getRequest(
        endpoint: ApiEndpoints.searchEndPoint,
        query: {
          "apiKey": "0f8e745ca6a5431f93122a400428c0e8",
          "q": query,
          "language": AppStyling.language,
        },
      );
      if (Response != null && Response.statusCode == 200) {
        ArticlesModel articlesModel = ArticlesModel.fromJson(Response.data);
        // print(articlesModel.totalResults.toString());
        return articlesModel;
      }
    } catch (e) {
      Future.error(e.toString());
    }
  }
}
