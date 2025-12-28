
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

import 'package:stagepfe/services/service_student.dart';

ServStudent _ServStudent = ServStudent();

class fet extends StatefulWidget {
  const fet({super.key});

  @override
  State<fet> createState() => _fetState();
}

class _fetState extends State<fet> {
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
                child: FutureBuilder<QuerySnapshot>(
                  future: _ServStudent.fetchstudent(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context, index) {
                            return Center(
                              child: Column(children: [
                              
                                Text(
                                  snapshot.data!.docs[index]['name'],
                                  style: TextStyle(fontSize: 30),
                                ),
                              ]),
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
