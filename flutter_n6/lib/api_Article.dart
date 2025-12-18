import 'package:dio/dio.dart';
import 'package:flutter_n6/model/My_Article.dart';

class API {
  Future<List<Article>> getAllProduct() async {
    var dio = Dio();
    List<Article> lsArticle = [];

    var response = await dio.get(
        'https://newsapi.org/v2/everything?q=tesla&from=2025-11-01&sortBy=publishedAt&apiKey=78705657934e49d48d2e306153d880e9'
    );

    if (response.statusCode == 200) {
      MyArticle data = MyArticle.fromJson(response.data);
      lsArticle = data.articles;
    } else {
      print("Lỗi rồi");
    }

    return lsArticle;
  }
}


var test_api = API();