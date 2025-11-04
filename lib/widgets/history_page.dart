import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  // Contoh data riwayat pesanan
  final List<Map<String, dynamic>> _orderHistory = [
    {
      'id': '1',
      'date': '20 Mei 2024',
      'items': ['Burger Classic', 'Es Teh Manis'],
      'total': 15.99
    },
    {
      'id': '2',
      'date': '18 Mei 2024',
      'items': ['Fries Large', 'Coca Cola'],
      'total': 8.99
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Pesanan'),
        centerTitle: true,
      ),
      body: _orderHistory.isEmpty
          ? const Center(child: Text('Belum ada riwayat pesanan'))
          : ListView.builder(
              itemCount: _orderHistory.length,
              itemBuilder: (context, index) {
                final order = _orderHistory[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                        [
                        Text('Pesanan #${order['id']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text('Tanggal: ${order['date']}'),
                        const SizedBox(height: 8),
                        Text('Item Pesanan:', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ...(order['items'] as List<String>).map((item) => Text('- $item')).toList(),
                        const SizedBox(height: 8),
                        Text('Total: \$${order['total'].toStringAsFixed(2)}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}