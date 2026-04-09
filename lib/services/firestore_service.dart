import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/pelanggan.dart';
import '../models/kendaraan.dart';
import '../models/sparepart.dart';
import '../models/jasa_servis.dart';
import '../models/mekanik.dart';
import '../models/supplier.dart';
import '../models/servis.dart';
import '../models/pembayaran.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- Pelanggan ---
  Stream<List<Pelanggan>> getPelanggan() {
    return _db.collection('pelanggan').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Pelanggan.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addPelanggan(Pelanggan pelanggan) {
    return _db.collection('pelanggan').add(pelanggan.toMap());
  }

  Future<void> updatePelanggan(Pelanggan pelanggan) {
    return _db.collection('pelanggan').doc(pelanggan.id).update(pelanggan.toMap());
  }

  Future<void> deletePelanggan(String id) {
    return _db.collection('pelanggan').doc(id).delete();
  }

  // --- Kendaraan ---
  Stream<List<Kendaraan>> getKendaraan() {
    return _db.collection('kendaraan').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Kendaraan.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addKendaraan(Kendaraan kendaraan) {
    return _db.collection('kendaraan').add(kendaraan.toMap());
  }

  Future<void> updateKendaraan(Kendaraan kendaraan) {
    return _db.collection('kendaraan').doc(kendaraan.id).update(kendaraan.toMap());
  }

  Future<void> deleteKendaraan(String id) {
    return _db.collection('kendaraan').doc(id).delete();
  }

  // --- Sparepart ---
  Stream<List<Sparepart>> getSparepart() {
    return _db.collection('sparepart').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Sparepart.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addSparepart(Sparepart part) {
    return _db.collection('sparepart').add(part.toMap());
  }

  Future<void> updateSparepart(Sparepart part) {
    return _db.collection('sparepart').doc(part.id).update(part.toMap());
  }

  Future<void> deleteSparepart(String id) {
    return _db.collection('sparepart').doc(id).delete();
  }

  // --- Jasa Servis ---
  Stream<List<JasaServis>> getJasaServis() {
    return _db.collection('jasa_servis').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => JasaServis.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addJasaServis(JasaServis jasa) {
    return _db.collection('jasa_servis').add(jasa.toMap());
  }

  Future<void> updateJasaServis(JasaServis jasa) {
    return _db.collection('jasa_servis').doc(jasa.id).update(jasa.toMap());
  }

  Future<void> deleteJasaServis(String id) {
    return _db.collection('jasa_servis').doc(id).delete();
  }

  // --- Mekanik ---
  Stream<List<Mekanik>> getMekanik() {
    return _db.collection('mekanik').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Mekanik.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addMekanik(Mekanik mekanik) {
    return _db.collection('mekanik').add(mekanik.toMap());
  }

  Future<void> updateMekanik(Mekanik mekanik) {
    return _db.collection('mekanik').doc(mekanik.id).update(mekanik.toMap());
  }

  Future<void> deleteMekanik(String id) {
    return _db.collection('mekanik').doc(id).delete();
  }

  // --- Supplier ---
  Stream<List<Supplier>> getSupplier() {
    return _db.collection('supplier').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Supplier.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addSupplier(Supplier supplier) {
    return _db.collection('supplier').add(supplier.toMap());
  }

  Future<void> updateSupplier(Supplier supplier) {
    return _db.collection('supplier').doc(supplier.id).update(supplier.toMap());
  }

  Future<void> deleteSupplier(String id) {
    return _db.collection('supplier').doc(id).delete();
  }

  // --- Servis ---
  Stream<List<Servis>> getServis() {
    return _db.collection('servis').orderBy('tanggal', descending: true).snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Servis.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> addServis(Servis servis) {
    return _db.collection('servis').add(servis.toMap());
  }

  Future<void> updateServis(Servis servis) async {
    await _db.collection('servis').doc(servis.id).update(servis.toMap());
  }
  
  Future<void> completeServis(Servis servis) async {
    WriteBatch batch = _db.batch();
    
    // Update servis status to Selesai
    servis.status = 'Selesai';
    batch.update(_db.collection('servis').doc(servis.id), {'status': 'Selesai'});
    
    // Subtract sparepart stock
    for (var part in servis.sparepart) {
      DocumentReference partRef = _db.collection('sparepart').doc(part.sparepartId);
      batch.update(partRef, {'stok': FieldValue.increment(-part.qty)});
      
      // record penggunaan sparepart
      DocumentReference usageRef = _db.collection('penggunaan_sparepart').doc();
      batch.set(usageRef, {
        'servisId': servis.id,
        'sparepartId': part.sparepartId,
        'qty': part.qty,
        'tanggal': FieldValue.serverTimestamp(),
      });
    }
    
    await batch.commit();
  }

  Future<void> deleteServis(String id) {
    return _db.collection('servis').doc(id).delete();
  }

  // --- Pembayaran ---
  Future<void> prosesPembayaran(Pembayaran pembayaran, Servis servis) async {
    WriteBatch batch = _db.batch();
    
    DocumentReference paymentRef = _db.collection('pembayaran').doc();
    batch.set(paymentRef, pembayaran.toMap());
    
    await batch.commit();
  }
  
  Stream<List<Pembayaran>> getPembayaran() {
    return _db.collection('pembayaran').orderBy('tanggal', descending: true).snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Pembayaran.fromMap(doc.data(), doc.id)).toList());
  }
}
