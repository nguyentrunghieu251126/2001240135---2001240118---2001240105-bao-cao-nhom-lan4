import 'package:flutter/material.dart';

import '../models/dienthoai.dart';
import '../models/gio_hang.dart';
import '../services/api_service.dart';

Widget anhDienThoai(
  String hinhAnh, {
  double size = 70,
  double? width,
  double? height,
}) {
  final w = width ?? size;
  final h = height ?? size;
  return Image.asset(
    'assets/images/$hinhAnh',
    width: w,
    height: h,
    fit: BoxFit.contain,
    errorBuilder: (_, __, ___) => SizedBox(
      width: w,
      height: h,
      child: Icon(
        Icons.phone_android,
        size: (w < h ? w : h) * 0.8,
        color: Colors.grey,
      ),
    ),
  );
}

class CuaHangScreen extends StatefulWidget {
  const CuaHangScreen({super.key});

  @override
  State<CuaHangScreen> createState() => _CuaHangScreenState();
}

class _CuaHangScreenState extends State<CuaHangScreen> {
  late Future<List<DienThoai>> _dsDienThoai;
  late Future<List<DienThoai>> _dsBanChay;

  @override
  void initState() {
    super.initState();
    _dsDienThoai = ApiService.layDienThoai();
    _dsBanChay = ApiService.layBanChay();
  }

  void _taiDuLieu() {
    setState(() {
      _dsDienThoai = ApiService.layDienThoai();
      _dsBanChay = ApiService.layBanChay();
    });
  }

  Future<void> _chonMua(DienThoai dt) async {
    final dongY = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xác nhận'),
        content: Text('Bạn muốn thêm "${dt.tenDT}" vào giỏ hàng?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Không'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Đồng ý'),
          ),
        ],
      ),
    );
    if (dongY == true) {
      GioHang.instance.them(dt);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Đã thêm ${dt.tenDT} vào giỏ hàng'),
            duration: const Duration(seconds: 1),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => _taiDuLieu(),
      child: ListView(
        children: [
          _tieuDe('Chọn sản phẩm bạn muốn sử dụng'),
          SizedBox(
            height: 330,
            child: FutureBuilder<List<DienThoai>>(
              future: _dsDienThoai,
              builder: (context, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snap.hasError) {
                  return LoiKetNoi(
                    loi: snap.error.toString(),
                    onThuLai: _taiDuLieu,
                  );
                }
                final ds = snap.data!;
                if (ds.isEmpty) {
                  return const Center(child: Text('Cửa hàng chưa có sản phẩm'));
                }
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: ds.length,
                  itemBuilder: (context, i) => _theSanPham(ds[i]),
                );
              },
            ),
          ),
          _tieuDe('Sản phẩm được lựa chọn nhiều nhất'),
          FutureBuilder<List<DienThoai>>(
            future: _dsBanChay,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snap.hasError || snap.data!.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: Text('Chưa có dữ liệu')),
                );
              }
              return Column(
                children: snap.data!
                    .map(
                      (dt) => ListTile(
                        leading: anhDienThoai(dt.hinhAnh, size: 48),
                        title: Text(dt.tenDT),
                        subtitle: Text(
                          '${formatGia(dt.gia)} • Đã bán ${dt.daBan}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.add_shopping_cart,
                            color: Colors.teal,
                          ),
                          onPressed: () => _chonMua(dt),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _tieuDe(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Center(
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
  );

  Widget _theSanPham(DienThoai dt) {
    return SizedBox(
      width: 200,
      child: Card(
        margin: const EdgeInsets.all(6),
        color: Colors.grey.shade100,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: anhDienThoai(dt.hinhAnh, width: 160, height: 150)),
              const SizedBox(height: 10),
              Text(
                dt.tenDT,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  dt.moTa,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      formatGia(dt.gia),
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.tealAccent.shade700,
                    ),
                    onPressed: () => _chonMua(dt),
                    icon: const Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoiKetNoi extends StatelessWidget {
  final String loi;
  final VoidCallback onThuLai;
  const LoiKetNoi({super.key, required this.loi, required this.onThuLai});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 40, color: Colors.grey),
            const SizedBox(height: 8),
            Text(
              'Không thể kết nối API\n${ApiService.host}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: onThuLai, child: const Text('Thử lại')),
          ],
        ),
      ),
    );
  }
}
