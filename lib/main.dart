import 'package:flutter/material.dart';
import 'mahasiswa_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(
          0xfff5f2ff,
        ), // soft purple seperti Gojek page
        body: const Center(
          child: MahasiswaCard(
            nama: "Riski Putra Alamzah",
            nim: "221080200100",
            prodi: "S1 Teknik Informatika",
            fotoUrl: "assets/images/1.jpg",
          ),
        ),
      ),
    );
  }
}
