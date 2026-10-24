class DienThoai {
  final String maDT;
  final String tenDT;
  final String moTa;
  final double gia;
  final String hinhAnh;
  final int daBan;

  DienThoai({
    required this.maDT,
    required this.tenDT,
    required this.moTa,
    required this.gia,
    required this.hinhAnh,
    this.daBan = 0,
  });

  factory DienThoai.fromJson(Map<String, dynamic> json) {
    return DienThoai(
      maDT: json['maDT'],
      tenDT: json['tenDT'],
      moTa: json['moTa'] ?? '',
      gia: (json['gia'] as num).toDouble(),
      hinhAnh: json['hinhAnh'] ?? '',
      daBan: json['daBan'] ?? 0,
    );
  }
}
