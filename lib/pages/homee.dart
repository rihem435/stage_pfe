import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';


class homee extends KFDrawerContent {
 

  @override
  State<homee> createState() => _homeeState();
}

class _homeeState extends State<homee> {
    int index = 0;
  List Screen = [homee() ,login3(), lists()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
            IconButton(onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
            Padding(
              padding: const EdgeInsets.all(90),
              child: Text('Profil'),
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => lists()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
      body:Container(
          decoration:BoxDecoration(
            gradient:LinearGradient(
              colors: [
                Color(0xFF190933),
                Color(0xFFEE9E8E),
                Color(0xFFFFDBC3),
                Color(0xFFFFF5E0),
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            )
          ),)
    );
  }
}