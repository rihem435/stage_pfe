import 'package:flutter/material.dart';



class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _currentTime = '';

  void fetchTime() {
    final currentTime = DateTime.now();
    setState(() {
      _currentTime = currentTime.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Time Request'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: fetchTime,
              child: Text('Obtenir l\'heure'),
            ),
            SizedBox(height: 20),
            Text(
              _currentTime,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
