import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

class st extends StatefulWidget {
  const st({super.key});

  @override
  State<st> createState() => _stState();
}

class _stState extends State<st> {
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
                    .where('address', isEqualTo: "sousse")
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          return Center(
                            child: Container(
                              height: 60,
                              child: Text(snapshot.data!.docs[index]['email'],style: TextStyle(fontSize: 30),),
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
