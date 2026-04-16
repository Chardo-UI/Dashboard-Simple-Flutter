import 'package:flutter/material.dart';
import 'package:dashboard/profile.dart';
import 'package:dashboard/kalkulator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Belajar Flutter Dashboard Simple',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Dashboard Simple'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyCalculator()),
                    );
                  },
                  child: Text('Kalkulator'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                    backgroundColor: Colors.green,
                    textStyle: TextStyle(fontSize: 18),
                    padding: EdgeInsetsDirectional.fromSTEB(20, 50, 20, 50)
                  ),
                ),
                SizedBox(width: 60),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfileApp()),
                    );
                  },
                  child: Text('ProfileSaya'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.green,
                    textStyle: TextStyle(fontSize: 18),
                    padding: EdgeInsetsDirectional.fromSTEB(20, 50, 20, 50)
                  ),
                ),
              ], 
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyCalculator()),
                    );
                  },
                  child: Text('Kalkulator'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.green,
                    textStyle: TextStyle(fontSize: 18),
                    padding: EdgeInsetsDirectional.fromSTEB(20, 50, 20, 50)
                  ),
                ),
                SizedBox(width: 60),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfileApp()),
                    );
                  },
                  child: Text('ProfileSaya'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.green,
                    textStyle: TextStyle(fontSize: 18),
                    padding: EdgeInsetsDirectional.fromSTEB(20, 50, 20, 50)
                  ),
                ),
              ], 
            ),
          ],
        ),
      ),
    );
  }
}
