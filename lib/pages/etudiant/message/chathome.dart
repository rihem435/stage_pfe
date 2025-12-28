
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';

import 'chat.dart';


FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

class chatHomeScreen extends KFDrawerContent {
  User etudient = _firebaseAuth.currentUser!;

  chatHomeScreen();
  @override
  _chatHomeScreenState createState() => _chatHomeScreenState();
}

class _chatHomeScreenState extends State<chatHomeScreen> {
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
              padding: const EdgeInsets.all(60),
              child: Text('Message',style: GoogleFonts.ubuntu(
                                                  color: Colors.white,
                                                  fontSize: 30),),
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
      body: StreamBuilder(
         stream: FirebaseFirestore.instance
                    .collection('student')
                    .doc(widget.etudient.uid)
                    .snapshots(),
        builder: (context, snapshot){
                if (snapshot.hasData){
                   var namerating= snapshot.data!['name'];
                   return Container(
        child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('student')
                .doc(widget.etudient.uid)
                .collection('message')
                .snapshots(),
            builder: (context, AsyncSnapshot snapshot) {
              if (snapshot.hasData) {
                return ListView.builder(
                    itemCount: snapshot.data.docs.length,
                    itemBuilder: (context, index) {
                      var friendId = snapshot.data.docs[index].id;
                      var lastMsg = snapshot.data.docs[index]['last_msg'];
                      
                     
                      if (snapshot.data.docs.length < 1) {
                        return Center(
                          child: Text("No Chats Available !"),
                        );
                      }
                      return StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection('offreur')
                            .doc(friendId)
                            .get()
                            .asStream(),
                        builder: (context, AsyncSnapshot asyncSnapshot) {
                          if (asyncSnapshot.hasData) {
                            var friend = asyncSnapshot.data;
                            return ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(80),
                                child: Image(
                                 image: AssetImage("assets/person.png"),
                                 
                                  height: 50,
                                ),
                              ),
                              title: Text(friend['nom']),
                              
                              subtitle: Container(
                                child: Text(
                                  "$lastMsg",
                                  style: TextStyle(color: Colors.grey),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ChatEtudient(
                                            currentUser: widget.etudient,
                                            friendId: friend['uid'],
                                            friendName: friend['nom'],
                                                   email: friend['email'],
                                                phone:friend['phone'],
                                                namerating: namerating,
                                            )));
                              },
                            );
                          }
                          return LinearProgressIndicator();
                        },
                      );
                    });
              }
              return Center(
                child: CircularProgressIndicator(),
              );
            }),
      );

   } else{
        return Container(color: Colors.white,);
      }
                }
        
    ));
  }
}
