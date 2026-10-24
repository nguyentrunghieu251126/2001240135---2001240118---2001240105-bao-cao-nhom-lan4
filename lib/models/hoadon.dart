class HoaDon {
  final int maHD;
  final DateTime ngayLap;
  final double tongTien;

  HoaDon({required this.maHD, required this.ngayLap, required this.tongTien});

  factory HoaDon.fromJson(Map<String, dynamic> json) {
    return HoaDon(
      maHD: json['maHD'],
      ngayLap: DateTime.parse(json['ngayLap']),
      tongTien: (json['tongTien'] as num).toDouble(),
    );
  }
}

class ChiTietHD {
  final String maDT;
  final String tenDT;
  final int soLuong;
  final double donGia;
  final double thanhTien;

  ChiTietHD({
    required this.maDT,
    required this.tenDT,
    required this.soLuong,
    required this.donGia,
    required this.thanhTien,
  });

  factory ChiTietHD.fromJson(Map<String, dynamic> json) {
    return ChiTietHD(
      maDT: json['maDT'],
      tenDT: json['tenDT'],
      soLuong: json['soLuong'],
      donGia: (json['donGia'] as num).toDouble(),
      thanhTien: (json['thanhTien'] as num).toDouble(),
    );
  }
}
