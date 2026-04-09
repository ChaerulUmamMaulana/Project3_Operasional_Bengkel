class Sparepart {
  String id;
  String kode;
  String nama;
  double hargaBeli;
  double hargaJual;
  int stok;

  Sparepart({
    required this.id,
    required this.kode,
    required this.nama,
    required this.hargaBeli,
    required this.hargaJual,
    required this.stok,
  });

  factory Sparepart.fromMap(Map<String, dynamic> map, String id) {
    return Sparepart(
      id: id,
      kode: map['kode'] ?? '',
      nama: map['nama'] ?? '',
      hargaBeli: (map['hargaBeli'] ?? 0).toDouble(),
      hargaJual: (map['hargaJual'] ?? 0).toDouble(),
      stok: map['stok'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'kode': kode,
      'nama': nama,
      'hargaBeli': hargaBeli,
      'hargaJual': hargaJual,
      'stok': stok,
    };
  }
}
