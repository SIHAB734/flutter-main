import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: BelajarForm(),
  ));
}

class BelajarForm extends StatefulWidget {
  const BelajarForm({super.key});

  @override
  State<BelajarForm> createState() => _BelajarFormState();
}

class _BelajarFormState extends State<BelajarForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Belajar Form Inputan"),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan NIM Anda",
                  labelText: "NIM",
                  icon: Icon(Icons.key),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Nama Lengkap Anda",
                  labelText: "Nama Lengkap",
                  icon: Icon(Icons.people),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Tempat Lahir Anda",
                  labelText: "Tempat Lahir",
                  icon: Icon(Icons.home),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Tanggal Lahir Anda",
                  labelText: "Tanggal Lahir",
                  icon: Icon(Icons.calendar_month),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Alamat Anda",
                  labelText: "Alamat",
                  icon: Icon(Icons.location_on),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // proses data
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Data diproses")),
                      );
                    }
                  },
                  child: const Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}