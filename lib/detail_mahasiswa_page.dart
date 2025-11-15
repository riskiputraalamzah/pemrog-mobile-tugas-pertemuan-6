import 'package:flutter/material.dart';

class DetailMahasiswaPage extends StatelessWidget {
  final String nama;
  final String nim;
  final String prodi;
  final String fotoUrl;

  const DetailMahasiswaPage({
    super.key,
    required this.nama,
    required this.nim,
    required this.prodi,
    required this.fotoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f2ff),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        title: const Text(
          "Detail Mahasiswa",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: Container(
            width: 370,
            padding: const EdgeInsets.all(26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Hero(
                  tag: fotoUrl,
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage(fotoUrl),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 14),

                Text("NIM : $nim", style: const TextStyle(fontSize: 17)),
                const SizedBox(height: 4),
                Text(
                  "Program Studi : $prodi",
                  style: const TextStyle(fontSize: 17),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Universitas Muhammadiyah Sidoarjo",
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Semester : 7",
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                const Text(
                  "IPK : 3.75",
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.blue.shade600,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      "Kembali",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
