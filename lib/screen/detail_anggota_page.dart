import 'package:flutter/material.dart';

class DetailAnggotaPage extends StatelessWidget {
  final Map<String, String> anggota;

  const DetailAnggotaPage({super.key, required this.anggota});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          'Detail Anggota',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Hero(
              tag: anggota['gambar']!,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(anggota['gambar']!),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              anggota['nama']!,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            Text('NPM: ${anggota['npm']}'),
            Text('Kelas: ${anggota['kelas']}'),
          ],
        ),
      ),
    );
  }
}
