import 'package:flutter/material.dart';
import 'package:dashboard/main.dart';

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('My Profile'),
        centerTitle: true,
        leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp()));
      },
    ),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("assets/images/profile_2.jpeg")
              ),
              SizedBox(height: 20),
              Text(
                'Charlie Armando Nainggolan',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "NIM: A18.2024.00131",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 15,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [

                        infoRow(Icons.email, 'charlie@gmail.com'),
                        Divider(),
                        infoRow(Icons.phone, '+6281234567890'),
                        Divider(),
                        infoRow(Icons.home, 'Pengadengan Kec. Wangon Kab. Banyumas'),
                        Divider(),
                        infoRow(Icons.date_range, '13 Juli 2004'),
                        Divider(),
                        infoRow(Icons.school, 'Universitas Dian Nuswantoro'),
                        Divider(),
                        infoRow(Icons.work, 'Mahasiswa')
                        ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),

              Row( 
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialIcon(Icons.facebook, Colors.blue),
                  SizedBox(width: 20),
                  socialIcon(Icons.camera_alt, Colors.blue),
                  SizedBox(width: 20),
                  socialIcon(Icons.code, Colors.pink),
                ],
              )
            ],
          ),
        )
      ),
    );
  }
  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue),
        SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
          ),
        )
      ],
    );
  }
  Widget socialIcon(IconData icon, Color color) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: color,
      child: Icon(icon, color: Colors.white),
    );
  }
}