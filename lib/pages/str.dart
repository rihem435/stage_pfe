import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

class str extends StatefulWidget {
  const str({super.key});

  @override
  State<str> createState() => _strState();
}

class _strState extends State<str> {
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
                    .collection('student')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          return Center(
                            child: Container(
                              height: 60,
                              child: Text(snapshot.data!.docs[index]['name'],
                              style: TextStyle(fontSize: 30),),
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
