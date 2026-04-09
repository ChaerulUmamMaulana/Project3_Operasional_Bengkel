import 'package:flutter/material.dart';

class MasterDataScreen extends StatelessWidget {
  const MasterDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Data Master'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Pelanggan'),
              Tab(text: 'Kendaraan'),
              Tab(text: 'Sparepart'),
              Tab(text: 'Jasa Servis'),
              Tab(text: 'Mekanik'),
              Tab(text: 'Supplier'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('CRUD Pelanggan')),
            Center(child: Text('CRUD Kendaraan')),
            Center(child: Text('CRUD Sparepart')),
            Center(child: Text('CRUD Jasa Servis')),
            Center(child: Text('CRUD Mekanik')),
            Center(child: Text('CRUD Supplier')),
          ],
        ),
      ),
    );
  }
}
