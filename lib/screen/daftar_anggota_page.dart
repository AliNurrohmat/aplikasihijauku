import 'package:flutter/material.dart';

class DaftarAnggotaPage extends StatelessWidget {
  const DaftarAnggotaPage({super.key});

  final List<Map<String, String>> anggota = const [
    {
      'nama': 'Ali Nurrohmat',
      'npm': '5520123002',
      'kelas': 'IF A',
      'gambar': 'image/anggota1.jpeg',
      'role': 'Ketua',
    },
    {
      'nama': 'Anggota 2',
      'npm': '87654321',
      'kelas': 'IF A',
      'gambar': 'image/anggota2.jpeg',
      'role': 'Anggota',
    },
    {
      'nama': 'Anggota 3',
      'npm': '11223344',
      'kelas': 'IF A',
      'gambar': 'image/anggota3.jpeg',
      'role': 'Anggota',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: anggota.length,
      itemBuilder: (context, index) {
        final data = anggota[index];

        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: Colors.green.shade300),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Foto Anggota
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.green, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 32,
                    backgroundImage: AssetImage(data['gambar']!),
                  ),
                ),

                const SizedBox(width: 14),

                // Data Anggota
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            data['nama']!,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (data['role'] == 'Ketua')
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Ketua',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('NPM   : ${data['npm']}'),
                      Text('Kelas : ${data['kelas']}'),
                    ],
                  ),
                ),

                const Icon(Icons.chevron_right, color: Colors.green),
              ],
            ),
          ),
        );
      },
    );
  }
}
