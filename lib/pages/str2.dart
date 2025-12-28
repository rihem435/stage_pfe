
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:stagepfe/services/service_student.dart';


ServStudent _ServStudent = ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

// ignore: must_be_immutable
class str2 extends StatefulWidget {
   str2({super.key});
  User user = _firebaseAuth.currentUser!;

  @override
  State<str2> createState() => _str2State();
}

class _str2State extends State<str2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            SizedBox(
              height: 100,
            ),
            Container(
              height: 300,
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('etudiant')
                    .where('address', isEqualTo: "kairouan") 
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          return Center(
                            child: Container(
                              height: 60,
                              child: Text(
                                snapshot.data!.docs[index]['email'],
                                style: TextStyle(fontSize: 30),
                              ),
                            ),
                          );
                        });
                  } else {
                    return Container(
                      color: Colors.red,
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
