import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditing = false;

  String nama = "Afizal Oktrio Nur Fajri";
  String email = "afizaloktrio@gmail.com";
  String jenisKelamin = "Laki-Laki";
  String telepon = "081325718463";
  String alamat = "Surakarta, Jawa Tengah";
  String tanggalLahir = "7 Oktober 2006";
  String pekerjaan = "Mahasiswa";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text("Profil Saya"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.check : Icons.edit),
            onPressed: () {
              setState(() {
                isEditing = !isEditing;
              });
            },
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔥 FOTO PROFIL
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3",
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 DATA PROFIL
          buildCard(Icons.person, "Nama", nama),
          buildCard(Icons.email, "Email", email),
          buildCard(Icons.male, "Jenis Kelamin", jenisKelamin),
          buildCard(Icons.phone, "Telepon", telepon),
          buildCard(Icons.location_on, "Alamat", alamat),
          buildCard(Icons.calendar_today, "Tanggal Lahir", tanggalLahir),
          buildCard(Icons.work, "Pekerjaan", pekerjaan),
        ],
      ),
    );
  }

  Widget buildCard(IconData icon, String title, String value) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
