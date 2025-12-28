import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/etudiant/profileClient.dart';

FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

class ratingaffiche1 extends StatefulWidget {
   User client = _firebaseAuth.currentUser!;

  @override
  State<ratingaffiche1> createState() => _ratingaffiche1State();
}

class _ratingaffiche1State extends State<ratingaffiche1> {
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: Text("Ratings",style: GoogleFonts.ubuntu(color: Colors.white,
        fontSize: 20)),
        centerTitle: true,
        backgroundColor:    Color(0xFFEE9E8E),
       
      ),
      body: Container(
       
        child: Column(
          children: [
            Stack(
             children:[ Container(width: 600,
              height: 700,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/note1.png"))
              ),),
            
             SizedBox(height: 50,),
            Container(
              
              height: 720,
              child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
        .collection('ratings')
        .where("uidrating",isEqualTo:client.uid )
        .snapshots(),
        builder: (context, snapshot) {
          
          if(snapshot.hasData){
            return  ListView.builder(
              
                itemCount: snapshot.data!.docs.length,
                itemBuilder:(context, index) {
              var _rating =snapshot.data!.docs[index]['value'];
                var namerating =snapshot.data!.docs[index]['namerating'];
                                              return 
                                              
                                              Padding(
                                                padding: const EdgeInsets.only(bottom: 10,top: 30),
                                                child: GestureDetector(
                                                  onTap: () {
                                                  
                                                  },
                                                child:
                                                Stack(
                                                  children: [
                                                    Container(
                                                      
                                                      decoration: BoxDecoration( 
                                                         
                                                         gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                              //            Color.fromARGB(255, 171, 221, 255),
                              //  Color.fromARGB(255, 191, 181, 255),
              
                                Color(0xFFFA8D1EF),
                                Color(0xFFFFEE5E0),
            
                                        ]
                                      ),
                                                        borderRadius: BorderRadius.circular(16)
                                                      ),
                                                      
                                             height:100,
                                             width: 600,
                                             margin: EdgeInsets.all(10),
                                            
                                             child:Row(
                                              children: [
                                                 SizedBox(width: 20,),
                                                 Container(
                                        height: 72,
                                         width: 72,
                                 
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEE9E8E),
                                  image: DecorationImage(
                                  image: AssetImage("assets/affaire2.png"
                                
                                  ),
                                   fit:BoxFit.cover
                                 ),
                                  shape: BoxShape.circle
                                 ),
                                 ),
                                              //  Text(snapshot.data!.docs[index]['timestamp']),
                                                SizedBox(width: 20,),
                                            Column(
                                              children: [
                                                 SizedBox(height: 10,),
                                                Text(namerating,style: GoogleFonts.ubuntu(color: Color(0xFF190933),
                                           fontSize: 20)),
                                                     SizedBox(height: 10,),
                                                RatingBar.builder(
                                                            initialRating: _rating,
                                                            minRating: 1,
                                                            direction: Axis.horizontal,
                                                            allowHalfRating: true,
                                                            itemCount: 5,
                                                            itemSize: 40,
                                                            itemBuilder: (context, _) => Icon(
                                                              Icons.star,
                                                              color: Colors.amber,
                                                            ),
                                                            onRatingUpdate: (value) {
                                                              setState(() {
                                                                _rating = value;
                                                              });
                                                            },
                                                          ),
                                              ],
                                            ),
                                              ],
                                             )
                                             
                                                    ),
                                                
                                                  ],
                                                ),
                                                ),
                                              );
                                           }
                                      );
         
          }else{
            return Container(
              
              color: Colors.white,
            );
          }
        }
      ),
            )
          ],
        ),
          ])
      ),
    );
  }
}