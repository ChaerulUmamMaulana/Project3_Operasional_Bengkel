import 'package:cloud_firestore/cloud_firestore.dart';

class Servis {
  String id;
  String pelangganId;
  String kendaraanId;
  String mekanikId;
  DateTime tanggal;
  String status; // 'Proses' or 'Selesai'
  double totalHarga;
  List<DetailServisJasa> jasa;
  List<DetailServisSparepart> sparepart;

  Servis({
    required this.id,
    required this.pelangganId,
    required this.kendaraanId,
    required this.mekanikId,
    required this.tanggal,
    required this.status,
    required this.totalHarga,
    required this.jasa,
    required this.sparepart,
  });

  factory Servis.fromMap(Map<String, dynamic> map, String id) {
    return Servis(
      id: id,
      pelangganId: map['pelangganId'] ?? '',
      kendaraanId: map['kendaraanId'] ?? '',
      mekanikId: map['mekanikId'] ?? '',
      tanggal: (map['tanggal'] as Timestamp).toDate(),
      status: map['status'] ?? 'Proses',
      totalHarga: (map['totalHarga'] ?? 0).toDouble(),
      jasa: (map['jasa'] as List<dynamic>?)?.map((e) => DetailServisJasa.fromMap(e as Map<String, dynamic>)).toList() ?? [],
      sparepart: (map['sparepart'] as List<dynamic>?)?.map((e) => DetailServisSparepart.fromMap(e as Map<String, dynamic>)).toList() ?? [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pelangganId': pelangganId,
      'kendaraanId': kendaraanId,
      'mekanikId': mekanikId,
      'tanggal': Timestamp.fromDate(tanggal),
      'status': status,
      'totalHarga': totalHarga,
      'jasa': jasa.map((e) => e.toMap()).toList(),
      'sparepart': sparepart.map((e) => e.toMap()).toList(),
    };
  }
}

class DetailServisJasa {
  String jasaId;
  String namaJasa;
  double harga;

  DetailServisJasa({
    required this.jasaId,
    required this.namaJasa,
    required this.harga,
  });

  factory DetailServisJasa.fromMap(Map<String, dynamic> map) {
    return DetailServisJasa(
      jasaId: map['jasaId'] ?? '',
      namaJasa: map['namaJasa'] ?? '',
      harga: (map['harga'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'jasaId': jasaId,
      'namaJasa': namaJasa,
      'harga': harga,
    };
  }
}

class DetailServisSparepart {
  String sparepartId;
  String namaSparepart;
  double hargaJual;
  int qty;
  double subtotal;

  DetailServisSparepart({
    required this.sparepartId,
    required this.namaSparepart,
    required this.hargaJual,
    required this.qty,
    required this.subtotal,
  });

  factory DetailServisSparepart.fromMap(Map<String, dynamic> map) {
    return DetailServisSparepart(
      sparepartId: map['sparepartId'] ?? '',
      namaSparepart: map['namaSparepart'] ?? '',
      hargaJual: (map['hargaJual'] ?? 0).toDouble(),
      qty: map['qty'] ?? 0,
      subtotal: (map['subtotal'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'sparepartId': sparepartId,
      'namaSparepart': namaSparepart,
      'hargaJual': hargaJual,
      'qty': qty,
      'subtotal': subtotal,
    };
  }
}
