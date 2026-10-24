import 'package:flutter/material.dart';

import '../models/gio_hang.dart';
import '../models/hoadon.dart';
import '../services/api_service.dart';
import 'cua_hang_screen.dart';

String formatNgay(DateTime d) {
  String hai(int n) => n.toString().padLeft(2, '0');
  return '${hai(d.day)}/${hai(d.month)}/${d.year} ${hai(d.hour)}:${hai(d.minute)}';
}

class HoaDonScreen extends StatefulWidget {
  const HoaDonScreen({super.key});
  @override
  State<HoaDonScreen> createState() => _HoaDonScreenState();
}

class _HoaDonScreenState extends State<HoaDonScreen> {
  late Future<List<HoaDon>> _future;
  @override
  void initState() {
    super.initState();
    _future = ApiService.layHoaDon();
  }

  Future<void> _lamMoi() async {
    setState(() => _future = ApiService.layHoaDon());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<HoaDon>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return LoiKetNoi(loi: snapshot.error.toString(), onThuLai: _lamMoi);
        }
        final ds = snapshot.data!;
        if (ds.isEmpty) {
          return const Center(child: Text('Chưa có hóa đơn'));
        }
        return RefreshIndicator(
          onRefresh: _lamMoi,
          child: ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: ds.length,
            itemBuilder: (_, i) {
              final hd = ds[i];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.receipt_long, color: Colors.orange),
                  title: Text('Hóa đơn #${hd.maHD}'),
                  subtitle: Text(formatNgay(hd.ngayLap)),
                  trailing: Text(
                    formatGia(hd.tongTien),
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChiTietHoaDonScreen(hoaDon: hd),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// Chi tiết hóa đơn
class ChiTietHoaDonScreen extends StatelessWidget {
  final HoaDon hoaDon;
  const ChiTietHoaDonScreen({super.key, required this.hoaDon});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chi tiết hóa đơn #${hoaDon.maHD}'),
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 239, 168, 4),
      ),
      body: FutureBuilder<List<ChiTietHD>>(
        future: ApiService.layChiTiet(hoaDon.maHD),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          final ct = snapshot.data!;
          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: ct
                      .map(
                        (c) => ListTile(
                          title: Text(c.tenDT),
                          subtitle: Text(
                            '${formatGia(c.donGia)} x ${c.soLuong}',
                          ),
                          trailing: Text(formatGia(c.thanhTien)),
                        ),
                      )
                      .toList(),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.grey.shade200,
                child: Text(
                  'Ngày lập: ${formatNgay(hoaDon.ngayLap)}\n'
                  'Tổng tiền: ${formatGia(hoaDon.tongTien)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
