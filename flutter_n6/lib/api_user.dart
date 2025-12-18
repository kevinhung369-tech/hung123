import 'package:dio/dio.dart';
import 'package:flutter_n6/model/user.dart';

class APIUser {
  final Dio _dio = Dio();

  // -------------------------------------
  // 1) LOGIN
  // -------------------------------------
  Future<String?> login(String username, String password) async {
    try {
      var response = await _dio.post(
        "https://dummyjson.com/auth/login",
        data: {
          "username": username,
          "password": password,
        },
      );

      if (response.statusCode == 200) {
        // Backend trả về accessToken
        String token = response.data["accessToken"];
        return token;
      }
    } catch (e) {
      print("Login error: $e");
    }

    return null;
  }

  // -------------------------------------
  // 2) GET USER INFO (Bearer Token)
  // -------------------------------------
  Future<MyUser?> getUserInfo(String token) async {
    try {
      var response = await _dio.get(
        "https://dummyjson.com/auth/me",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        return MyUser.fromJson(response.data);
      }
    } catch (e) {
      print("Get User error: $e");
    }

    return null;
  }
}

var apiUser = APIUser();
