import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/employeur/profileEtudient.dart';
import 'package:stagepfe/services/service_student.dart';

import 'delet.dart';




ServStudent _authServiceServStudent =ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;



final _regisKey = GlobalKey<FormState>();
class homeclient extends  KFDrawerContent {
   
User client = _firebaseAuth.currentUser!;
  @override
  State<homeclient> createState() => _homeclientState();
}

class _homeclientState extends State<homeclient> {
 
   
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
            IconButton(onPressed: widget.onMenuPressed, icon: Icon(Icons.menu),color: Colors.white,),
            Padding(
              padding: const EdgeInsets.all(70),
              child: Text('My demands'),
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
        backgroundColor:   Colors.white,
      body: 
       
        StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('offreur')
            .doc(widget.client.uid)
            .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasData){
             var namerating = snapshot.data!["nom"];
           
            return Container(
              
              height: 800,
              width: 700,
            
              child: Center(
                child: Column(
                  children: [
                    // Text("hhg"),
                    SizedBox(height: 40,),
                    Container(
                     
                          height: 628,
                           width: 700,    
              
               child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
            .collection('demande')
            .where('uidOffre', isEqualTo: widget.client.uid)
            .snapshots(),
            builder: (context, snapshot) {
              if(snapshot.hasData){
                return  ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder:(context, index) {
                  
              
                                                  return Padding(
                                                    padding: const EdgeInsets.only(bottom: 10),
                                                    child: GestureDetector(
                                                   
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
                  
                                 Color(0xFFFFDBC3),
                                Color(0xFFFFDBC3),
                
                                            ]
                                          ),
                                                            borderRadius: BorderRadius.circular(30)
                                                          ),
                                                          
                                                 height:110,
                                                 width: 500,
                                                 margin: EdgeInsets.all(10),
                                                
                                                 child:Row(
                                                        children: [
                                                         SizedBox(width: 20,),
                                                          Container(
                                                            
                                                             height:140,
                                                             width: 250,
                                                             decoration: BoxDecoration(
                                                              
                                                               borderRadius: BorderRadius.circular(30)
                                                             ),
                                                             child: Column(
                                                              children: [
                                                                SizedBox(height: 20,),
                                                                 Row(
                                                                  children: [
                                                                    
                                                                    
                                                                      Icon(Icons.work),
                                                                      SizedBox(width: 20,),
                                                                      Text(snapshot.data!.docs[index]['nameOffre'],
                                                                       style: GoogleFonts.ubuntu(
                                                                      color:  Color(0xFF190933),
                                                                      fontSize: 18,
                                                                      fontWeight: FontWeight.w500
                                                                     ),),
                                                                  
                                                                
                                                                       
                                                                        
                                                                  ],
                                                                 ),
                                                                 SizedBox(height: 12,),
                                                                 Row(
                                                                  children: [
                                                                       Icon(Icons.person),
                                                                         SizedBox(width: 20,),
                                                                     Text(snapshot.data!.docs[index]['nameStudent'],
                                                                       style: GoogleFonts.ubuntu(
                                                                      color:  Color(0xFF190933),
                                                                      fontSize: 18,
                                                                      fontWeight: FontWeight.w500
                                                                     ),),
                                                                    
                                                                   
                                                                  ],
                                                                 
                                                                 )
              
                                                              ]),
                                                              
                                                          ),
                                                          SizedBox(width: 1,),
                                                            IconButton(onPressed:() {
                                                       
                                                     Navigator.push(
                                  context, MaterialPageRoute(builder: (_) => ProfilePageEtudient(
                                  nameStudent: snapshot.data!.docs[index]['nameStudent'], 
                                  //  nameOffre: snapshot.data!.docs[index]['nameOffre'],
                                    phone: snapshot.data!.docs[index]['phone'],
                                    email: snapshot.data!.docs[index]['email'],
                                    namerating:namerating, 
                                   uid:snapshot.data!.docs[index]['uid'], 
                                   // phone:snapshot.data!.docs[index]['phone'], 
                                   
        
                                   )));
                                                      }, icon: Icon(Icons.check_box),
                                                    color: Color.fromARGB(255, 69, 248, 69),),
                                                       IconButton(
                                                    icon: Icon(Icons.delete,
                                                        color: Colors.red,
                                                        size: 20),
                                                    onPressed: () async {
                                                      showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              deletDemandes(
                                                                adTutor: snapshot
                                                                    .data!
                                                                    .docs[index]
                                                                    .id,
                                                              ));
                                                    },
                                                  )
                                                            
                                                                    
                                                        ],
                                                       
                                                 ),
                                                
                                                 
                                                        ),
                                                    
                                                      ],
                                                    ),
                                                    ),
                                                  );
                                               }
                                          );
              }else{
                return Container();
              }
                    }
                    )
                    ,),
                ]
                    ),
               
                ),
            
            );
         }else{
          return Container(color: Colors.white,);
         }
          }

        )
       
       
    
    
        );
                    
              
         
        
  }
}