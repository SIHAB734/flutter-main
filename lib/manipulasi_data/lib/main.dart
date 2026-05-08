import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<String> dataList = ['Item 1', 'Item 2', 'Item 3'];

  // Method untuk menambahkan item baru ke dalam daftar
  void addItem() {
    setState(() {
      dataList.add('New Item');
    });
  }

  // Method untuk memperbarui item di dalam daftar
  void updateItem(int index) {
    setState(() {
      dataList[index] = 'Updated Item';
    });
  }

  // Method untuk menghapus item dari daftar
  void deleteItem(int index) {
    setState(() {
      dataList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contoh Data Manipulasi'),
        ),
        body: ListView.builder(
          itemCount: dataList.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(dataList[index]),
              onTap: () {
                // Memperbarui item yang diklik
                updateItem(index);
              },
              onLongPress: () {
                // Menghapus item yang ditekan lama
                deleteItem(index);
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Menambahkan item baru
            addItem();
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}