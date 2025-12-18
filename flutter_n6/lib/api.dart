import 'package:dio/dio.dart';
import 'package:flutter_n6/model/model.dart';

class API{
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    List<Product> lsProduct = [];
    var response = await dio.request('https://fakestoreapi.com/products');

    if(response.statusCode == 200){
      List ls = response.data;
      lsProduct = ls.map((json) => Product.fromJson(json)).toList();
    }
    else {
      print("Loi roi");
    }
    return lsProduct;
  }
}

var test_api = API();