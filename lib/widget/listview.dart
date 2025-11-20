import 'package:flutter/material.dart';
import 'package:tugas_6/models/wisata.dart';
import 'package:tugas_6/screen/detailpage.dart';

class TampilanList extends StatelessWidget {
  final Wisata wisata = Wisata();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: wisata.data.length,
      itemBuilder: (context, index) {
        final item = wisata.data[index];

        return InkWell(
onTap: () {
  print("Item diklik: ${item['nama']}");
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => HalamanDetail(data: item),
    ),
  );
},

          child: Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(item['gambar']!, width: 60, fit: BoxFit.cover),
              title: Text(item['nama']!),
              subtitle: Text(item['lokasi']!.isEmpty ? "Lokasi tidak tersedia" : item['lokasi']!),
            ),
          ),
        );
      },
    );
  }
}