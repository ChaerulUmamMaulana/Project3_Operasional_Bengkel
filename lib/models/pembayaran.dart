import 'package:cloud_firestore/cloud_firestore.dart';

class Pembayaran {
  String id;
  String servisId;
  double totalBiaya;
  double jumlahBayar;
  double kembalian;
  DateTime tanggal;

  Pembayaran({
    required this.id,
    required this.servisId,
    required this.totalBiaya,
    required this.jumlahBayar,
    required this.kembalian,
    required this.tanggal,
  });

  factory Pembayaran.fromMap(Map<String, dynamic> map, String id) {
    return Pembayaran(
      id: id,
      servisId: map['servisId'] ?? '',
      totalBiaya: (map['totalBiaya'] ?? 0).toDouble(),
      jumlahBayar: (map['jumlahBayar'] ?? 0).toDouble(),
      kembalian: (map['kembalian'] ?? 0).toDouble(),
      tanggal: (map['tanggal'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'servisId': servisId,
      'totalBiaya': totalBiaya,
      'jumlahBayar': jumlahBayar,
      'kembalian': kembalian,
      'tanggal': Timestamp.fromDate(tanggal),
    };
  }
}
