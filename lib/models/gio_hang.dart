import 'package:flutter/foundation.dart';

import 'dienthoai.dart';

class CartItem {
  final DienThoai dienThoai;
  int soLuong;

  CartItem({required this.dienThoai, this.soLuong = 1});

  double get thanhTien => dienThoai.gia * soLuong;
}

class GioHang extends ChangeNotifier {
  GioHang._();
  static final GioHang instance = GioHang._();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get tongSoLuong => _items.fold(0, (s, e) => s + e.soLuong);
  double get tongTien => _items.fold(0.0, (s, e) => s + e.thanhTien);

  void them(DienThoai dt) {
    final i = _items.indexWhere((e) => e.dienThoai.maDT == dt.maDT);
    if (i >= 0) {
      _items[i].soLuong++;
    } else {
      _items.add(CartItem(dienThoai: dt));
    }
    notifyListeners();
  }

  void xoa(String maDT) {
    _items.removeWhere((e) => e.dienThoai.maDT == maDT);
    notifyListeners();
  }

  void xoaHet() {
    _items.clear();
    notifyListeners();
  }
}

String formatGia(double gia) {
  final phanNguyen = gia.truncate();
  final phanLe = ((gia - phanNguyen) * 10).round();
  final s = phanNguyen.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  if (phanLe > 0) buf.write(',$phanLe');
  return '${buf.toString()} đ';
}
