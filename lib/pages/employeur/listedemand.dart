import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/employeur/profileEtudient.dart';

import 'package:stagepfe/utils/global.dart';

import '../../services/service_student.dart';
import 'delet.dart';

ServStudent _ServStudent = ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

final _regisKey = GlobalKey<FormState>();

class demandes extends KFDrawerContent {
  demandes();
  User client = _firebaseAuth.currentUser!;
  @override
  State<demandes> createState() => _demandesState();
}

class _demandesState extends State<demandes> {
  //final String uid;
  // required
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color(0xFF06504F),
          shadowColor: Color(0xFF07FAEE),
          title: Row(
            children: [
              IconButton(
                  onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
              Padding(
                padding: const EdgeInsets.only(left: 100),
                child: Text('Requests'),
              ),
            ],
          ),
          actions: [
            IconButton(
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => loginof()),
                      (route) => false);
                },
                icon: Icon(Icons.logout))
          ],
        ),
        body: Container(
          margin: EdgeInsets.all(8),
          height: 1000,
          width: 500,
          child: Center(
            child: Column(children: [
              Container(
                height: 628,
                width: 700,
                child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('demande')
                        .where("uidOffre", isEqualTo:  widget.client.uid)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return ListView.builder(
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder: (context, index) {
                              global.uidstudent =
                                  snapshot.data!.docs[index]['uidStudent'];
                              return Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 1, top: 5),
                                child: GestureDetector(
                                  onTap: () {},
                                  child: Stack(
                                    children: [
                                      Container(
                                          decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    Color(0xFF04A4A8),
                                                    Color(0xFF04A4A8),
                                                  ]),
                                              borderRadius:
                                                  BorderRadius.circular(16)),
                                          height: 130,
                                          width: 700,
                                          margin: EdgeInsets.all(10),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 20,
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                    width: 80,
                                                    height: 80,
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFF09EFFF),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              40),
                                                      image: DecorationImage(
                                                          image: AssetImage(
                                                              "assets/4.png"),
                                                          fit: BoxFit.cover),
                                                    ),
                                                  ),
                                                  Column(children: [
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 30,
                                                        ),
                                                        Text(
                                                          snapshot.data!
                                                                  .docs[index]
                                                              ['nameStudent'],
                                                          style: GoogleFonts
                                                              .ubuntu(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: 12,
                                                    ),
                                                    Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 50,
                                                        ),
                                                        Text(
                                                          snapshot.data!
                                                                  .docs[index]
                                                              ['nameOffre'],
                                                          style: GoogleFonts
                                                              .ubuntu(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ]),
                                                ],
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              IconButton(
                                                onPressed: () {
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) => ProfilePageEtudient(
                                                           nameStudent: snapshot.data!.docs[index]['nameStudent'], 
                              //  nameOffre: snapshot.data!.docs[index]['nameOffre'],
                                phone: snapshot.data!.docs[index]['phone'],
                                email: snapshot.data!.docs[index]['email'],
                               uid:snapshot.data!.docs[index]['uid'], namerating: '', //name: null ,
                               )));
                                                },
                                                icon: Icon(Icons.check_box),
                                                color: Color(0xFF2CFF2C),
                                              ),
                                              IconButton(
                                                icon: Icon(Icons.delete,
                                                    color: Colors.red,
                                                    size: 32),
                                                onPressed: () async {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          deletDemandes(
                                                            adTutor: snapshot
                                                                .data!
                                                                .docs[index]
                                                                .id,
                                                          ));
                                                },
                                              )
                                            ],
                                          )),
                                    ],
                                  ),
                                ),
                              );
                            });
                      } else {
                        return Container();
                      }
                    }),
              ),
            ]),
          ),
        ));
  }
}