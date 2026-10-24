import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/dienthoai.dart';
import '../models/gio_hang.dart';
import '../models/hoadon.dart';

class ApiService {
  static String get host {
    if (kIsWeb) return 'http://localhost:5130';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5130';
    }
    return 'http://localhost:5130';
  }

  static const _timeout = Duration(seconds: 10);

  // Danh sách điện thoại
  static Future<List<DienThoai>> layDienThoai() async {
    final res = await http
        .get(Uri.parse('$host/api/DienThoai'))
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Lỗi tải sản phẩm (${res.statusCode})');
    }
    return (jsonDecode(res.body) as List)
        .map((e) => DienThoai.fromJson(e))
        .toList();
  }

  static Future<List<DienThoai>> layBanChay({int top = 5}) async {
    final res = await http
        .get(Uri.parse('$host/api/DienThoai/banchay?top=$top'))
        .timeout(_timeout);
    if (res.statusCode != 200) throw Exception('Lỗi tải sản phẩm bán chạy');
    return (jsonDecode(res.body) as List)
        .map((e) => DienThoai.fromJson(e))
        .toList();
  }

  // Danh sách hóa đơn
  static Future<List<HoaDon>> layHoaDon() async {
    final res = await http.get(Uri.parse('$host/api/HoaDon')).timeout(_timeout);
    if (res.statusCode != 200) throw Exception('Lỗi tải hóa đơn');
    return (jsonDecode(res.body) as List)
        .map((e) => HoaDon.fromJson(e))
        .toList();
  }

  // Lấy chi tiết hóa đơn
  static Future<List<ChiTietHD>> layChiTiet(int maHD) async {
    final res = await http
        .get(Uri.parse('$host/api/HoaDon/$maHD'))
        .timeout(_timeout);
    if (res.statusCode != 200) throw Exception('Lỗi tải chi tiết');
    return (jsonDecode(res.body) as List)
        .map((e) => ChiTietHD.fromJson(e))
        .toList();
  }

  // Thanh toán
  static Future<HoaDon> thanhToan(List<CartItem> items) async {
    final res = await http
        .post(
          Uri.parse('$host/api/HoaDon'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'chiTiet': items
                .map((e) => {'maDT': e.dienThoai.maDT, 'soLuong': e.soLuong})
                .toList(),
          }),
        )
        .timeout(_timeout);

    if (res.statusCode == 200 || res.statusCode == 201) {
      return HoaDon.fromJson(jsonDecode(res.body));
    }
    throw Exception('Lỗi thanh toán (${res.statusCode}): ${res.body}');
  }
}
