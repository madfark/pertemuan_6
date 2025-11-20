import 'package:flutter/material.dart';
import 'package:tugas_6/widget/gridview.dart';
import 'package:tugas_6/widget/listview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Daftar Wisata"),
          backgroundColor: Colors.lightBlue,
          bottom: TabBar(
            labelColor: Colors.white,
            dividerColor: Colors.white,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'List View'),
              Tab(icon: Icon(Icons.grid_on), text: 'Grid View'),
            ],
          ),
        ),
        body: TabBarView(children: [TampilanList(), TampilanGrid()]),
      ),
    );
  }
}
