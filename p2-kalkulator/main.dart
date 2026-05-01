import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Sederhana',
      home: KalkulatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  @override
  _KalkulatorPageState createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  final TextEditingController angka1Controller = TextEditingController();
  final TextEditingController angka2Controller = TextEditingController();

  String operasi = "Tambah";
  String hasil = "";

  // Fungsi operasi
  double tambah(double a, double b) => a + b;
  double kurang(double a, double b) => a - b;
  double kali(double a, double b) => a * b;
  double bagi(double a, double b) => a / b;

  void hitung() {
    setState(() {
      String a = angka1Controller.text;
      String b = angka2Controller.text;

      // Validasi kosong
      if (a.isEmpty || b.isEmpty) {
        hasil = "Input tidak boleh kosong!";
        return;
      }

      double? angka1 = double.tryParse(a);
      double? angka2 = double.tryParse(b);

      // Validasi angka
      if (angka1 == null || angka2 == null) {
        hasil = "Input harus berupa angka!";
        return;
      }

      // Operasi
      if (operasi == "Tambah") {
        hasil = tambah(angka1, angka2).toString();
      } else if (operasi == "Kurang") {
        hasil = kurang(angka1, angka2).toString();
      } else if (operasi == "Kali") {
        hasil = kali(angka1, angka2).toString();
      } else if (operasi == "Bagi") {
        if (angka2 == 0) {
          hasil = "Tidak dapat membagi dengan nol!";
        } else {
          hasil = bagi(angka1, angka2).toString();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalkulator Sederhana"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: angka1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Angka 1"),
            ),
            TextField(
              controller: angka2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Angka 2"),
            ),

            SizedBox(height: 10),

            DropdownButton<String>(
              value: operasi,
              items: ["Tambah", "Kurang", "Kali", "Bagi"]
                  .map((op) => DropdownMenuItem(
                value: op,
                child: Text(op),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  operasi = value!;
                });
              },
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: hitung,
              child: Text("Hitung"),
            ),

            SizedBox(height: 20),

            Text(
              "Hasil: $hasil",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}