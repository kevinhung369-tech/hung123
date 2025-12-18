import 'package:flutter/material.dart';
import 'package:flutter_n6/tonghopbaitap.dart';

void main() {
  //tạo đối tượng MyApp, có thể sử dụng new hoặc không
  //MyApp app = MyApp();
  runApp(MyApp()); // sử dụng trực tiếp MyApp -> đối tượng vô danh
}

class MyApp extends StatelessWidget {
  //hàm tạo
  const MyApp({super.key});

  //ghi đè, trong lớp cha StatelessWidget cũng có phương thức build
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //trang chủ:
      home: TongHopBaiTap(), //import file myhomepage.dart
    );
  }
}
