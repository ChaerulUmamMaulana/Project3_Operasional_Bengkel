class Pelanggan {
  String id;
  String nama;
  String noHp;
  String alamat;

  Pelanggan({
    required this.id,
    required this.nama,
    required this.noHp,
    required this.alamat,
  });

  factory Pelanggan.fromMap(Map<String, dynamic> map, String id) {
    return Pelanggan(
      id: id,
      nama: map['nama'] ?? '',
      noHp: map['noHp'] ?? '',
      alamat: map['alamat'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'noHp': noHp,
      'alamat': alamat,
    };
  }
}
