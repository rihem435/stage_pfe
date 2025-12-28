
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';

import 'package:stagepfe/services/service_student.dart';

ServStudent _ServiceStudent = ServStudent();

class fet22 extends KFDrawerContent{
 

  @override
  State<fet22> createState() => _fet22State();
}

class _fet22State extends State<fet22> {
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
              padding: const EdgeInsets.all(50),
              child: Text('My requests'),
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
        child: Column(
          children: [
            SizedBox(
              height: 100,
            ),
            Container(
                height: 500,
                child: FutureBuilder<QuerySnapshot>(
                  future: _ServiceStudent.fetchstudentSp("Kairouan"),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                                  EdgeInsets.only(left: 20, right: 20, top: 20),
                              child: Container(
                                  height: 130,
                                  color: Colors.pinkAccent,
                                  child: ExpansionTile(
        iconColor: Color.fromARGB(255, 227, 153, 153),
        onExpansionChanged: (bool expanded){

        },
          title:Text(snapshot.data!.docs[index]['name'], style: GoogleFonts.yesevaOne(
            fontSize: 15,
            color: Colors.white
          ),) ,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Padding(
                padding: const EdgeInsets.only(),
                child: ListTile(
                  title: Text(snapshot.data!.docs[index]['phone'],
                  style: GoogleFonts.yesevaOne(
            fontSize: 15,
            color:Colors.amber,
          ),),
                ),
              ),
            )
          ],
      ),),
                            );
                          });
                    } else {
                      return Container();
                    }
                  },
                ))
          ],
        ),
      ),
    );
  }
}
