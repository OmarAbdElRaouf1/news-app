import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsServices {
  final Dio dio;

  NewsServices(this.dio);

  Future<List<ArticleModel>> getTopHeadlines({
    required String category,
  }) async {
    try {
      Response response = await dio.get(
          'https://newsapi.org/v2/top-headlines?country=us&country=$category&apiKey=411d8b7856b94cecaac171caa8fd1a8a');
      Map<String, dynamic> JsonData = response.data;

      List<dynamic> articles = JsonData['articles'];

      List<ArticleModel> articlesList = [];

      for (var article in articles) {
        ArticleModel articleModel = ArticleModel(
          image: article['urlToImage'],
          title: article['title'],
          subTitle: article['description'],
        );
        articlesList.add(articleModel);
      }
      return articlesList;
    } catch (e) {
      return [];
    }
  }
}
