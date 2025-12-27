import 'package:flutter/material.dart';

class MakananPage extends StatelessWidget {
  const MakananPage({super.key});

  final List<String> makanan = const [
    'Sate Maranggi',
    'Nasi Goreng',
    'Manisan Cianjur',
    'Jukut Goreng',
    'Nasi Liwet',
    'Ayam Puyang',
    'Soto Cianjur',
    'Kue Mochi',
    'Tauco',
    'Pepes Ayam',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: makanan.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.green.shade50,
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: Colors.green.shade300),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: const Icon(Icons.restaurant, color: Colors.green),
            ),
            title: Text(
              makanan[index],
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.green,
              ),
            ),
          ),
        );
      },
    );
  }
}
