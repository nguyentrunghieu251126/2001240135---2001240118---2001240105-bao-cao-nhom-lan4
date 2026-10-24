import 'package:flutter/material.dart';

import '../models/gio_hang.dart';
import '../services/api_service.dart';
import 'cua_hang_screen.dart';

class GioHangScreen extends StatefulWidget {
  const GioHangScreen({super.key});

  @override
  State<GioHangScreen> createState() => _GioHangScreenState();
}

class _GioHangScreenState extends State<GioHangScreen> {
  final gioHang = GioHang.instance;
  bool _dangThanhToan = false;

  Future<void> _thanhToan() async {
    setState(() => _dangThanhToan = true);
    try {
      final hd = await ApiService.thanhToan(gioHang.items);
      gioHang.xoaHet();
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Thanh toán thành công'),
          content: Text(
            'Mã hóa đơn: ${hd.maHD}\n'
            'Tổng tiền: ${formatGia(hd.tongTien)}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _dangThanhToan = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gioHang,
      builder: (context, _) {
        if (gioHang.isEmpty) {
          return const Center(
            child: Text('Giỏ hàng trống', style: TextStyle(fontSize: 20)),
          );
        }
        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(10),
                children: gioHang.items.map((item) {
                  final dt = item.dienThoai;
                  return Card(
                    child: ListTile(
                      leading: anhDienThoai(dt.hinhAnh, size: 50),
                      title: Text(dt.tenDT),
                      subtitle: Text(
                        '${formatGia(dt.gia)} x ${item.soLuong} = ${formatGia(item.thanhTien)}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => gioHang.xoa(dt.maDT),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tổng: ${formatGia(gioHang.tongTien)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 239, 168, 4),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _dangThanhToan ? null : _thanhToan,
                    child: _dangThanhToan
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Thanh toán'),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
