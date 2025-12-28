import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import '../profileEtudient.dart';
import '../profilestudentnote.dart';
import 'message1.dart';
import 'onemessage1.dart';



FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

class Chatclient extends StatelessWidget {
  final User currentUser1;
  final String friendId1;
  final String friendName1;
  final String email;
  final String phone;
  final String namerating;
  Chatclient({
    required this.currentUser1,
    required this.friendId1,
    required this.friendName1,
   required this.email,
   required this.phone,
   required this.namerating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  Color(0xFFEE9E8E),
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(80),
              child: Image(
                               image: AssetImage("assets/person.png"),
                               
                height: 40,
              ),
            ),
            SizedBox(
              width: 8,
            ),
            Text(
              friendName1,
              style: TextStyle(fontSize: 20),
            )
          ],

        ),
          actions: [
          IconButton(
              onPressed: ()  {
           
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Profilenotage(nameStudent: friendName1,phone:phone, email: email,  uid:friendId1, namerating: namerating,)),
                   );
              },
              icon: Icon(Icons.account_circle))
        ],
      ),
      body: Column(
        children: [
          Expanded(
              child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25))),
            child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("offreur")
                    .doc(currentUser1.uid)
                    .collection('message1')
                    .doc(friendId1)
                    .collection('chats')
                    .orderBy("date1", descending: true)
                    .snapshots(),
                builder: (context, AsyncSnapshot snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data.docs.length < 1) {
                      return Center(
                        child: Text("Say Hi"),
                      );
                    }
                    return ListView.builder(
                        itemCount: snapshot.data.docs.length,
                        reverse: true,
                        physics: BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          bool isMe = snapshot.data.docs[index]['senderId1'] ==
                              currentUser1.uid;
                          return SingleMessage1(
                              message1: snapshot.data.docs[index]['message1'],
                              isMe1: isMe);
                        });
                  }
                  return Center(child: CircularProgressIndicator());
                }),
          )),
          MessageTextField1(_firebaseAuth.currentUser!.uid, friendId1),
        ],
      ),
    );
  }
}
