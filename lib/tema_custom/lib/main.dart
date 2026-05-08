import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Theme Example',
      theme: customTheme(), // Menggunakan tema kustom yang telah dibuat
      home: const HomePage(),
    );
  }
}

// Fungsi untuk membuat tema kustom
ThemeData customTheme() {
  return ThemeData(
    primaryColor: Colors.blue, // Warna aksen
    scaffoldBackgroundColor: Colors.white, // Warna latar belakang
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 24, fontWeight: FontWeight.bold, // Gaya teks untuk judul
      ),
      bodyLarge: TextStyle(
        fontSize: 16, color: Colors.black87, // Gaya teks untuk konten
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, // Warna tombol diangkat
        textStyle: const TextStyle(fontSize: 18), // Gaya teks tombol diangkat
        padding: const EdgeInsets.symmetric(
          vertical: 12, horizontal: 24, // Padding tombol diangkat
        ),
      ),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: Colors.orange,
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Theme Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Welcome to Custom Theme Example',
              style: Theme.of(context)
                  .textTheme
                  .displayLarge, // Menggunakan gaya teks judul dari tema kustom
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // Menggunakan tombol diangkat dengan gaya dari tema kustom
              onPressed: () {
                // Handle button tap
              },
              child: const Text('Press Me'),
            ),
          ],
        ),
      ),
    );
  }
}