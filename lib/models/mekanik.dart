class Mekanik {
  String id;
  String nama;
  String noHp;

  Mekanik({
    required this.id,
    required this.nama,
    required this.noHp,
  });

  factory Mekanik.fromMap(Map<String, dynamic> map, String id) {
    return Mekanik(
      id: id,
      nama: map['nama'] ?? '',
      noHp: map['noHp'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'noHp': noHp,
    };
  }
}
