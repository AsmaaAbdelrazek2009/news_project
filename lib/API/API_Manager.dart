import 'package:dio/dio.dart';
import 'package:news_project/Models/Articles_response.dart';
import 'package:news_project/Models/Sources_response.dart';

abstract final class ApiManager {
  static Future <List<Sourcee>> loadSources() async {
    final dio = Dio();
    Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines/sources?apiKey=ad90001db13948a0bff2e4c444c39e9d");
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      Map<String, dynamic> jason = response.data;
      SourcesResponse sourcesResponse = SourcesResponse.fromJson(jason);
      return sourcesResponse.sources;
    }
    throw "Error";
  }

  static Future <List<Article>> loadArticles(String sourceid) async {
    final dio = Dio();
    Response response = await dio.get(
        "https://newsapi.org/v2/everything?q=bitcoin&apiKey=ad90001db13948a0bff2e4c444c39e9d&sources=$sourceid");
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      Map<String, dynamic> jason = response.data;
      ArticleResponse articlesResponse = ArticleResponse.fromJson(jason);
      return articlesResponse.articles;
    }
    throw "Error";
  }


}