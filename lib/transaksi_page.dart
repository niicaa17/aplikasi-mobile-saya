import 'package:flutter/material.dart';

class TransaksiPage extends StatelessWidget {
  const TransaksiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> transaksi = [
      {
        'judul': 'Pembelian Produk A',
        'tanggal': '16 Juni 2025',
        'jumlah': 'Rp100.000',
      },
      {
        'judul': 'Langganan Premium',
        'tanggal': '15 Juni 2025',
        'jumlah': 'Rp75.000',
      },
      {
        'judul': 'Top Up Saldo',
        'tanggal': '14 Juni 2025',
        'jumlah': 'Rp150.000',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Riwayat Transaksi',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.pinkAccent,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: transaksi.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final item = transaksi[index];
                  return ListTile(
                    leading: const Icon(
                      Icons.receipt_long,
                      color: Colors.pinkAccent,
                    ),
                    title: Text(
                      item['judul']!,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(item['tanggal']!),
                    trailing: Text(
                      item['jumlah']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
