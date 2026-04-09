class JasaServis {
  String id;
  String nama;
  double harga;

  JasaServis({
    required this.id,
    required this.nama,
    required this.harga,
  });

  factory JasaServis.fromMap(Map<String, dynamic> map, String id) {
    return JasaServis(
      id: id,
      nama: map['nama'] ?? '',
      harga: (map['harga'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'harga': harga,
    };
  }
}
