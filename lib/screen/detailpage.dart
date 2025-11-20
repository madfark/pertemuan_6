import 'package:flutter/material.dart';

class HalamanDetail extends StatelessWidget {
  final Map<String, String> data;

  HalamanDetail({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(data['nama'] ?? 'Detail'),
        backgroundColor: Colors.lightBlue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Gambar
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    data['gambar']!,
                    height: 230,
                    fit: BoxFit.cover,
                  ),
                ),

                // Info
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['nama']!,
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        data['lokasi']!.isEmpty ? "Lokasi tidak tersedia" : data['lokasi']!,
                        style: TextStyle(fontSize: 18, color: Colors.lightBlue),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        data['Deskripsi']!.isEmpty
                            ? "Belum ada deskripsi untuk wisata ini."
                            : data['Deskripsi']!,
                        style: TextStyle(fontSize: 16, height: 1.5),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            padding: EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: 
                            
                          Text("Kunjungi", style: TextStyle(fontSize: 18,color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}