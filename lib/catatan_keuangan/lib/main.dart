import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '92202075 - Catatan Keuangan Pribadi',
      home: Scaffold(
        // ignore: avoid_unnecessary_containers
        body: Container(
          // MENGGUNAKAN COLUMN KARENA ADA DUA OBJEK YANG INGIN DIPISAHKAN
          // PERTAMA ADALAH HEADER BESERTA SUMMARYNYA DAN YANG KEDUA ADALAH HISTORY
          child: Column(
            children: <Widget>[
              // KITA GUNAKAN STACK UNTUK MENGATUR POSITION HEADER
              // SERTA CONTAINER UNTUK SUMMARY
              Stack(
                children: <Widget>[backgroundHeader(), summaryCash()],
              ),

              // BAGIAN INI AKAN MENAMPILKAN HISTORY PENGELUARAN
              cardDetail('Makan Siang', 'Beli Makan Di Warung Padang', '15.000', 'out'),
              cardDetail('Bonus', 'Dapat Hibah Penelitian', '30.000.000', 'in'),
              cardDetail('Beli Baju', 'Baju Kemeja Kantor', '250.000', 'out'),
            ],
          ),
        ),
      ),
    );
  }
}

Widget cardDetail(title, description, price, type) {
  // BUAT CARD
  return Card(
    // DENGAN MARGIN YANG DISESUAIKAN
    margin: const EdgeInsets.only(top: 15, left: 15, right: 15),
    // DENGAN KETEBALAN AGAR MEMBENTUK SHADOW SENILAI 8
    elevation: 8,
    // CHILD DARI CARD MENGGUNAKAN LISTTILE AGAR LEBIH MUDAH MENGATUR AREANYA
    // KARENA SECARA DEFAULT LISTTILE TELAH TERBAGI MENJADI 3 BAGIAN
    // POSISI KIRI (LEADING), TENGAH (TITLE), BAWAH TENGAH (SUBTITLE) DAN KANAN (TRAILING)
    // SEHINGGA KITA HANYA TINGGAL MEMASUKKAN TEKS YANG SESUAI
    child: ListTile(
      leading: Icon(
        type == 'out'
            ? Icons.subdirectory_arrow_left
            : Icons.subdirectory_arrow_right,
        color: type == 'out' ? Colors.redAccent : Colors.lightGreen,
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(description),
      trailing: Text(
        // ignore: prefer_interpolation_to_compose_strings
        'Rp ' + price,
        style: TextStyle(
          color: type == 'out' ? Colors.redAccent : Colors.lightGreen,
        ),
      ),
    ),
  );
}

Widget summaryCash() {
  // CONTAINER KEDUA INI BERWARNA PUTIH, KITA SET POSITIONEDNYA
  // DENGAN MENENTUKAN VALUE DARI TOP DAN LEFT AGAR BERADA DI TENGAH
  return Positioned(
    top: 180,
    left: 20,
    // CONTAINER KEDUA INI KITA BUAT LEBIH KECIL DENGAN
    // MENENTUKAN WIDTH DAN HEIGHTNYA TERBATAS
    child: Container(
      width: 370,
      height: 140,
      // SAMA HALNYA DENGAN CONTAINER SEBELUMNYA, WARNANYA DI-SET
      // DAN BORDERRADIUSNYA KALI INI BERBEDA, KITA SET KE-4 SISINYA AGAR MELENGKUNG
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      // CHILD DARI CONTAINER INI DI-SET PADDINGNYA AGAR TERDAPAT JARAK DARI ATAS
      child: Padding(
        padding: const EdgeInsets.only(top: 30),
        // KARENA ADA DUA BAGIAN YANG BERBARIS DARI KIRI KE KANAN MAKA KITA GUNAKAN ROW
        child: Row(
          // MAIN ALIGNMENTNYA DI-SET SPACEAROUND AGAR KEDUA OBJEKNYA ADA JARAK YANG SESUAI
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // MASING-MASING OBJECT MENGGUNAKAN COLUMN LAGI ADA
            // DUA BUAT TEKS YANG INGIN DITAMPILKAN SECARA VERTICAL
            Column(
              children: const <Widget>[
                Text('Penghasilan'),
                Divider(),
                Text(
                  'Rp 30.000.000',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Column(
              children: const <Widget>[
                Text('Pengeluaran'),
                Divider(),
                Text(
                  'Rp 265.000',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget backgroundHeader() {
  // CONTAINER PERTAMA SEBAGAI BACKGROUND HEADER
  return Container(
    width: double.infinity,
    height: 250,
    decoration: const BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
    ),
  );
}