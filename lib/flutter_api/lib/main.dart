import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> dataList = []; // List untuk menyimpan data dari API

  @override
  void initState() {
    super.initState();
    fetchData(); // Panggil method fetchData saat widget diinisialisasi
  }

  Future<void> fetchData() async {
    // Lakukan permintaan GET ke API
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

    // Cek jika respons berhasil (status code 200)
    if (response.statusCode == 200) {
      // Dekode data JSON
      final jsonData = jsonDecode(response.body);

      setState(() {
        // Perbarui dataList dengan data yang diterima dari API
        dataList = jsonData;
      });
    } else {
      // Tampilkan pesan kesalahan jika respons tidak berhasil
      debugPrint('Failed to load data: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('API Data Example'),
      ),
      body: dataList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: dataList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                      dataList[index]['title']), // Menampilkan judul dari setiap item
                  subtitle: Text(
                      dataList[index]['body']), // Menampilkan isi dari setiap item
                );
              },
            ),
    );
  }
}