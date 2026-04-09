class Supplier {
  String id;
  String nama;
  String noHp;
  String alamat;

  Supplier({
    required this.id,
    required this.nama,
    required this.noHp,
    required this.alamat,
  });

  factory Supplier.fromMap(Map<String, dynamic> map, String id) {
    return Supplier(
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
