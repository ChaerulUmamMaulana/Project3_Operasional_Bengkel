import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import 'master/master_data_screen.dart';
import 'transaksi/transaksi_servis_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Bengkel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthService>().logout();
            },
          ),
        ],
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildMenu(context, 'Data Master', Icons.storage, Colors.blue, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MasterDataScreen()),
            );
          }),
          _buildMenu(
            context,
            'Transaksi Servis',
            Icons.build,
            Colors.orange,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TransaksiServisScreen(),
                ),
              );
            },
          ),
          _buildMenu(context, 'Pembayaran', Icons.payment, Colors.green, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const Scaffold(
                  body: Center(child: Text('Pembayaran Coming Soon')),
                ),
              ),
            );
          }),
          _buildMenu(context, 'Laporan', Icons.picture_as_pdf, Colors.red, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const Scaffold(
                  body: Center(child: Text('Laporan Coming Soon')),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMenu(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: color.withOpacity(0.1),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: color, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
