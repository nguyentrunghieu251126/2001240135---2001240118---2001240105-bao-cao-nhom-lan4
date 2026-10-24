import 'package:flutter/material.dart';

import 'home_pages.dart';

void main() {
  runApp(MyApp());
}

// Khởi tạo chương trình
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MainPage());
  }
}

// Giao diện main
class MainPage extends StatelessWidget {
  const MainPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/huit.png', width: 130, height: 130),
            SizedBox(height: 10),
            Text(
              "Cửa hàng điện thoại",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            SizedBox(height: 10),
            Text(
              "140 Lê Trọng Tấn, Tân Phú, TP Hồ Chí Minh",
              style: TextStyle(fontWeight: FontWeight(400), fontSize: 18),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HomePages()),
              ),
              child: Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}
