import 'package:flutter/material.dart';

class TransaksiServisScreen extends StatelessWidget {
  const TransaksiServisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaksi Servis')),
      body: const Center(child: Text('Input Servis, Detail Servis, Status')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add Servis
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Servis berhasil dibuat')));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
