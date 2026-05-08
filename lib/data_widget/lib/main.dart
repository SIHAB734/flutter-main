import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  // Data yang akan ditampilkan dalam widget
  final List<String> dataList = ['Item 1', 'Item 2', 'Item 3', 'Item 4'];

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Data Display Example'),
        ),
        body: ListView.builder(
          itemCount: dataList.length,
          itemBuilder: (context, index) {
            // Untuk setiap item dalam data list, buat widget ListTile
            return ListTile(
              title: Text(dataList[index]), // Teks sesuai dengan data
              onTap: () {
                // Tindakan yang akan diambil saat item diklik
                debugPrint('Item ${index + 1} clicked');
              },
            );
          },
        ),
      ),
    );
  }
}