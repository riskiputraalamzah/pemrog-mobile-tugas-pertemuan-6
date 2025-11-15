import 'package:flutter/material.dart';
import 'detail_mahasiswa_page.dart';

class MahasiswaCard extends StatelessWidget {
  final String nama;
  final String nim;
  final String prodi;
  final String fotoUrl;

  const MahasiswaCard({
    super.key,
    required this.nama,
    required this.nim,
    required this.prodi,
    required this.fotoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      splashColor: Colors.blue.withOpacity(0.2),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailMahasiswaPage(
              fotoUrl: fotoUrl,
              nama: nama,
              nim: nim,
              prodi: prodi,
            ),
          ),
        );
      },
      child: Card(
        elevation: 3,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Hero(
                tag: fotoUrl,
                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage(fotoUrl),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                nama,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 6),

              Text("NIM: $nim", style: const TextStyle(fontSize: 16)),
              Text("Prodi: $prodi", style: const TextStyle(fontSize: 16)),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailMahasiswaPage(
                          fotoUrl: fotoUrl,
                          nama: nama,
                          nim: nim,
                          prodi: prodi,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.blue.shade600,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "Lihat Detail",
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
    );
  }
}
