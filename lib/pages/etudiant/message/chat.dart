import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stagepfe/pages/etudiant/profilempnote.dart';

import '../../employeur/profilestudentnote.dart';
import 'message.dart';
import 'oneMessage.dart';


FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

class ChatEtudient extends StatelessWidget {
  final User currentUser;
  final String friendId;
  final String friendName;
  final String email;
  final String phone;
  final String namerating;
 

  ChatEtudient({
    required this.currentUser,
    required this.friendId,
    required this.friendName,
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
              friendName,
              style: TextStyle(fontSize: 20),
            ),
            
          ],
           
        ),
        actions: [
          IconButton(
              onPressed: ()  {
           
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Profilenotageemp(nameemp: friendName,phone:phone, email: email,  uid:friendId, namerating: namerating, )),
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
                    topRight: Radius.circular(25))
                    ),
            child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("student")
                    .doc(currentUser.uid)
                    .collection('message')
                    .doc(friendId)
                    .collection('chats')
                    .orderBy("date", descending: true)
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
                          bool isMe = snapshot.data.docs[index]['senderId'] ==
                              currentUser.uid;
                          return SingleMessage(
                              message: snapshot.data.docs[index]['message'],
                              
                              isMe: isMe);
                        });
                  }
                  return Center(child: CircularProgressIndicator());
                }),
          )),
          MessageTextField(_firebaseAuth.currentUser!.uid, friendId),
        ],
      ),
    );
  }

  
}
