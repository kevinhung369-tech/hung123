import 'package:flutter/material.dart';
import 'package:flutter_n6/MyPlace.dart';
import 'package:flutter_n6/baitap1_2710.dart';
import 'package:flutter_n6/baitap2_2710.dart';
import 'package:flutter_n6/dangki.dart';
import 'package:flutter_n6/dangnhap.dart';
import 'package:flutter_n6/demo_classroom.dart';
import 'package:flutter_n6/Color_Changer_App.dart';
import 'package:flutter_n6/Countdown.dart';
import 'package:flutter_n6/Counter_App.dart';
import 'package:flutter_n6/my_products.dart';
// import 'package:flutter_n6/my_product.dart'; // ví dụ bài API

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TongHopBaiTap(),
    );
  }
}

class TongHopBaiTap extends StatefulWidget {
  const TongHopBaiTap({super.key});

  @override
  State<TongHopBaiTap> createState() => _TongHopBaiTapState();
}

class _TongHopBaiTapState extends State<TongHopBaiTap> {
  int selectedIndex = 0;

  final List<String> danhSachBaiTap = [
    'Bài classroom',
    'Bài app đổi màu',
    'Bài đếm ngược(thời gian)',
    'Bài đếm số',
    'Địa điểm du lịch',
    'Chi tiết địa điểm',
    'Đặt phòng',
    'Đăng kí',
    'Đăng nhập (API)',
    'Sản phẩm'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  elevation: 0,
  centerTitle: true,
  title: const Text(
    'Tổng hợp bài tập',
    style: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 20,
      letterSpacing: 0.5,
    ),
  ),
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFF2196F3), // xanh dương
          Color(0xFF21CBF3), // xanh nhạt
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ),
  leading: Builder(
    builder: (context) => IconButton(
      icon: const Icon(Icons.menu_rounded, size: 28),
      onPressed: () => Scaffold.of(context).openDrawer(),
    ),
  ),
  actions: [
    IconButton(
      icon: const Icon(Icons.dashboard_customize_outlined),
      onPressed: () {},
    ),
  ],
),

      /// MENU
      drawer: Drawer(
        child: ListView.builder(
          itemCount: danhSachBaiTap.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(danhSachBaiTap[index]),
              selected: selectedIndex == index,
              onTap: () {
                setState(() => selectedIndex = index);
                Navigator.pop(context);
              },
            );
          },
        ),
      ),

      /// BODY
      body: getNoiDungBaiTap(selectedIndex),
    );
  }

  /// =============================
  /// NƠI QUAN TRỌNG NHẤT
  /// =============================
  Widget getNoiDungBaiTap(int index) {
    switch (index) {
      case 0:
        return const DanhSachLopHoc(); // demo_classroom.dart

      case 1:
        return const ColorDisplayPage();

      case 2:
        return const TimerScreen();

      case 3:
        return const CounterPage();

      case 4:
        return const HomeScreen();

      case 5:
        return const Myplace();

      case 6:
        return const HotelListScreen();

      case 7:
        return const RegisterPage();

      case 8:
        return const LoginPage(); 
      
      case 9:
        return const MyProduct(); 

      default:
        return const Center(child: Text('Chọn bài tập'));
    }
  }
}
