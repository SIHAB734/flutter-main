import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    title: '92202075 - List View Nested',
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // membuat title app bar berada di tengah atas
        title: const Text('Arie Gunawan - List View Nested'),
      ),
      // bungkus semua widget di dalam listview terlebih dahulu
      // widget di dalam listview seperti padding, singlechildscrollview, dan listview
      body: ListView(
        children: [
          // Padding Headline News
          const Padding(
            padding: EdgeInsets.only(top: 20, left: 15),
            child: Text('Headline News'),
          ),

          // SingleChildScrollView berfungsi untuk membuat widget dapat discroll
          // fungsinya hampir sama dengan listview
          SingleChildScrollView(
            // untuk merubah arah scroll menjadi ke kanan
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // Image Container 1
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Container(
                    width: 200,
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://cdn.pixabay.com/photo/2016/10/19/08/57/mountains-1752433_340.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                // Image Container 2
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Container(
                    width: 200,
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://cdn.pixabay.com/photo/2016/08/27/14/38/mountains-1624284_340.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Padding List All News
          const Padding(
            padding: EdgeInsets.only(top: 15, left: 15),
            child: Text('List All News'),
          ),

          // membuat listview di dalam listview
          // perhatikan beberapa properti di dalamnya untuk menghindari error
          ListView(
            // Jika tidak menyetel properti shrinkWrap, ListView akan sebesar indukenya
            // Jika menyetelnya ke true, maka besarnya akan menyesuaikan
            // dengan ukuran content di dalamnya
            shrinkWrap: true,

            // membuat widget tidak dapat discroll sendiri
            // scrolling mengikuti parent
            physics: const NeverScrollableScrollPhysics(),

            children: [
              // ListTile 1
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://cdn.pixabay.com/photo/2016/11/23/18/29/cloudy-1854241_340.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: const Text('judul pertama'),
                subtitle: const Text('deskripsi pertama'),
                trailing: const Icon(Icons.bookmark),
              ),

              // ListTile 2
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://cdn.pixabay.com/photo/2016/11/23/18/29/cloudy-1854241_340.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: const Text('judul kedua'),
                subtitle: const Text('deskripsi kedua'),
                trailing: const Icon(Icons.bookmark),
              ),
            ],
          ),
        ],
      ),
    );
  }
}