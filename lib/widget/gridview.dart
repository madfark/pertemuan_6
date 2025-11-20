import 'package:flutter/material.dart';
import 'package:tugas_6/models/wisata.dart';
import 'package:tugas_6/screen/detailpage.dart';


class TampilanGrid extends StatelessWidget {
  final Wisata wisata = Wisata();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: wisata.data.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.75,
      ),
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
            elevation: 5,
            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    item['gambar']!,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item['nama']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}