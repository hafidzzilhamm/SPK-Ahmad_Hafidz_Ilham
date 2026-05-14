class Smartphone {
  final int? id;
  final String namaHp;
  final double harga;
  final double ram;
  final double kamera;
  final double baterai;
  double? skor;

  Smartphone({
    this.id,
    required this.namaHp,
    required this.harga,
    required this.ram,
    required this.kamera,
    required this.baterai,
    this.skor,
  });

  factory Smartphone.fromJson(Map<String, dynamic> json) {
    return Smartphone(
      id: _toInt(json['id']),
      namaHp: json['nama_hp']?.toString() ?? '',
      harga: _toDouble(json['harga']),
      ram: _toDouble(json['ram']),
      kamera: _toDouble(json['kamera']),
      baterai: _toDouble(json['baterai']),
      skor: json['skor'] == null ? null : _toDouble(json['skor']),
    );
  }

  Map<String, dynamic> toJson() => {
    'nama_hp': namaHp,
    'harga': harga,
    'ram': ram,
    'kamera': kamera,
    'baterai': baterai,
  };

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.parse(value);
    throw FormatException('Nilai tidak valid: $value');
  }

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
