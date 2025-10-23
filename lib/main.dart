import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilApp());
}

class ProfilApp extends StatelessWidget {
  const ProfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Diri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilPage(),
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Profil Diri',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // FOTO PROFIL
              const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/couple-bus-sunset.jpg'),
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 20),

              // NAMA
              const Text(
                'Faqih Kusuma Asror',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 6),

              // DESKRIPSI
              const Text(
                'Mahasiswa Informatika Universitas Muhammadiyah Sidoarjo',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 25),

              // KARTU KONTAK
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: const [
                        ListTile(
                          leading: Icon(Icons.email, color: Colors.blue),
                          title: Text('FaqihKusuma@gmail.com'),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.phone, color: Colors.blue),
                          title: Text('085157693443'),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.location_on, color: Colors.blue),
                          title: Text('Sidoarjo'),
                        ),
                      ],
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
