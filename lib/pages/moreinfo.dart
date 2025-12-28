

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/utils/global.dart';

import '../models/demande.dart';
import '../services/service_student.dart';

FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
ServStudent _servStudent = ServStudent();

class moreinfo extends KFDrawerContent {
  final String uidOffer;
  final String cityOffer;
  final String uidStudent;
  final String nameStudent;
 // final String hourdebOffer;
 // final String hourfinOffer;
  final String salaryOffer;
  final String nameOffer;
  final String descOffer;
  final String dateOffer;
 // final String imageURL;
  moreinfo({
    required this.uidOffer,
    required this.uidStudent,
    required this.cityOffer,
    required this.nameStudent,
    required this.salaryOffer,
   // required this.hourdebOffer,
    //required this.hourfinOffer,
    required this.nameOffer,
    required this.descOffer,
    required this.dateOffer,
    //required this.imageURL,
  });
  @override
  State<moreinfo> createState() => _moreinfoState();
}

class _moreinfoState extends State<moreinfo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFF2FC3BB),
        shadowColor: Color(0xFF07FAEE),
        title: Row(
          children: [
            IconButton(onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
            Padding(
              padding: const EdgeInsets.only(left: 120),
              child: Text('Offer'),
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => login3()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
      backgroundColor: Color(0xFF04A4A8),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 40, left: 30),
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                      color: Color(0xFF06F7A7),
                      offset: Offset(-9, -9),
                      blurRadius: 50),
                  BoxShadow(
                      color: Color(0xFF37F0B2),
                      offset: Offset(9, 9),
                      blurRadius: 50)
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/4.png",
                     // "${global.imageOffer}",
                      height: 280,
                      width: 280,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              "${widget.nameOffer}",
              style: GoogleFonts.oswald(
                color: Colors.white,
                fontSize: 40,
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Text(
              "${widget.descOffer}",
              style: GoogleFonts.oswald(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Text(
              "Date: ${widget.dateOffer}",
              style: GoogleFonts.oswald(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 60),
            child: Row(
              children: [
                Container(
                    height: 40,
                    width: 70,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 5,
                        ),
                        Icon(
                          Icons.monetization_on_rounded,
                          color: Color(0xFF2FC3BB),
                        ),
                        Text("${widget.salaryOffer}"),
                      ],
                    )),
                SizedBox(
                  width: 10,
                ),
                Container(
                    height: 40,
                    width: 60,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 6,
                        ),
                        Icon(
                          Icons.hourglass_top,
                          color: Color(0xFF2FC3BB),
                        ),
                        Text("vv"),
                      ],
                    )),
                SizedBox(
                  width: 10,
                ),
                Container(
                    height: 40,
                    width: 60,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 6,
                        ),
                        Icon(
                          Icons.hourglass_bottom_outlined,
                          color: Color(0xFF2FC3BB),
                        ),
                        Text("hhh"),
                      ],
                    )),
                SizedBox(
                  width: 20,
                ),
                Container(
                    height: 40,
                    width: 80,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 5,
                        ),
                        Icon(
                          Icons.place,
                          color: Color(0xFF2FC3BB),
                        ),
                        Text("${widget.cityOffer}"),
                      ],
                    )),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30, left: 20),
            child: Container(
              height: 54,
              width: 300,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(colors: [
                    Color(0xFF0C4142),
                    Color(0xFF0C7C7E),
                  ])),
              child: CupertinoButton(
                child: Text('Demander', style: TextStyle(color: Colors.white)),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => lists()));
                  Demande demande = Demande(
                    uidStudent: widget.uidStudent,
                    nameStudent: widget.nameStudent,
                    uidOffre: widget.uidOffer,
                    uid: _firebaseAuth.currentUser!.uid,
                    nameOffre: widget.nameOffer, email: '', phone: '', nameOffreur: '',
                  );
                  _servStudent.createDemande(
                      _firebaseAuth.currentUser!.uid, demande);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

