import 'package:flutter/material.dart';

import 'models/gio_hang.dart';
import 'screens/cua_hang_screen.dart';
import 'screens/gio_hang_screen.dart';
import 'screens/hoa_don_screen.dart';

// Giao diện drawer
class HomePages extends StatefulWidget {
  const HomePages({super.key});
  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    CuaHangScreen(),
    GioHangScreen(),
    HoaDonScreen(),
  ];

  final List<String> _titles = const [
    "Cửa hàng điện thoại",
    "Giỏ hàng",
    "Hóa đơn",
  ];

  static const int _quayLai = 3;

  Widget listTitle(String title, int index, IconData icon) {
    final bool selected = _selectedIndex == index;
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      selected: selected,
      selectedTileColor: Colors.blue.shade700,
      onTap: () {
        Navigator.pop(context);
        if (index == _quayLai) {
          Navigator.pop(context);
          return;
        }
        setState(() {
          _selectedIndex = index;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Tiêu đề
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Text(_titles[_selectedIndex]),
        backgroundColor: const Color.fromARGB(255, 239, 168, 4),
        centerTitle: true,
        actions: [
          ListenableBuilder(
            listenable: GioHang.instance,
            builder: (context, _) {
              final soLuong = GioHang.instance.tongSoLuong;
              return IconButton(
                onPressed: () => setState(() => _selectedIndex = 1),
                icon: Badge(
                  isLabelVisible: soLuong > 0,
                  label: Text('$soLuong'),
                  child: const Icon(Icons.shopping_cart, size: 30),
                ),
              );
            },
          ),
          const SizedBox(width: 6),
        ],
      ),

      // Cấu hình drawer
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              accountName: const Text(
                "Bài Tập Nhóm",
                style: TextStyle(color: Colors.black),
              ),
              accountEmail: const Text(
                "huit@edu.vn",
                style: TextStyle(color: Colors.black),
              ),
              decoration: const BoxDecoration(color: Colors.white),
              currentAccountPictureSize: const Size.square(70),
              currentAccountPicture: CircleAvatar(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(200),
                  child: Image.asset('assets/images/huit.png'),
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.blue,
                child: Column(
                  children: [
                    listTitle("Cửa hàng", 0, Icons.home),
                    listTitle("Giỏ hàng", 1, Icons.shopping_cart),
                    listTitle("Hóa đơn", 2, Icons.receipt_long),
                    listTitle("Quay lại", _quayLai, Icons.arrow_back),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      body: _pages[_selectedIndex],
    );
  }
}
