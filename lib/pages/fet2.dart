
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

import 'package:stagepfe/services/service_student.dart';

ServStudent _ServiceStudent = ServStudent();

class fet2 extends StatefulWidget {
  const fet2({super.key});

  @override
  State<fet2> createState() => _fet2State();
}

class _fet2State extends State<fet2> {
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
                                  height: 80,
                                  color: Colors.pinkAccent,
                                  child: ListTile(
                                    title: Text(
                                      snapshot.data!.docs[index]['name'],
                                    
                                    ),
                                    subtitle: Text(
                                      snapshot.data!.docs[index]['name'],
                                      
                                    ),
                                    trailing: IconButton(
                                      onPressed: () {},
                                      icon:
                                          Icon(Icons.edit, color: Colors.black),
                                    ),
                                  )),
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
