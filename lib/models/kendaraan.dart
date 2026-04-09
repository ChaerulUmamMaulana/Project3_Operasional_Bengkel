class Kendaraan {
  String id;
  String pelangganId;
  String platNomor;
  String merk;
  String tipe;
  String tahun;

  Kendaraan({
    required this.id,
    required this.pelangganId,
    required this.platNomor,
    required this.merk,
    required this.tipe,
    required this.tahun,
  });

  factory Kendaraan.fromMap(Map<String, dynamic> map, String id) {
    return Kendaraan(
      id: id,
      pelangganId: map['pelangganId'] ?? '',
      platNomor: map['platNomor'] ?? '',
      merk: map['merk'] ?? '',
      tipe: map['tipe'] ?? '',
      tahun: map['tahun'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pelangganId': pelangganId,
      'platNomor': platNomor,
      'merk': merk,
      'tipe': tipe,
      'tahun': tahun,
    };
  }
}
