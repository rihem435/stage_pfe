import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/profileClient.dart';

import '../../services/service_offreur.dart';
import '../../services/service_student.dart';
import 'deletdemande.dart';


ServStudent _authServiceStudent =ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;



final _regisKey = GlobalKey<FormState>();
class homeEtudient extends KFDrawerContent{
   homeEtudient();
User docteur = _firebaseAuth.currentUser!;

  @override
  State<homeEtudient> createState() => _homeEtudientState();
}

class _homeEtudientState extends State<homeEtudient> {
 
   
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
              padding: const EdgeInsets.all(80),
              child: Text('History',style: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFF5E0),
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
      body:  
        Container(
          height: 800,
          width: 700,
         
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 20,),
                Container(
                 
                      height: 628,
          width: 700,    
          
           child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
        .collection('demande')
        .where('uid', isEqualTo: widget.docteur.uid)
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
                             
                           //  Color(0xFFffd2d3),
                            Color.fromRGBO(254, 220, 213, 1),
                             // Color(0xFF190933),
                                  Color(0xFFfedcd5),
                                   Color(0xFFEE9E8E),
           
                                        ]
                                      ),
                                       borderRadius: BorderRadius.only(
                                     topLeft: Radius.circular(56),
                          //   bottomLeft: Radius.circular(150),
                              bottomRight: Radius.circular(56)
                ),                
                                                      ),
                                                      
                                             height:110,
                                             width: 500,
                                             margin: EdgeInsets.all(10),
                                            
                                             child:Row(
                                                    children: [
                                                    SizedBox(width: 20,),
                                                      Container(
                                                        
                                                         
                                                         height:100,
                                                         width: 250,
                                                         decoration: BoxDecoration(
                                                          
                                                           borderRadius: BorderRadius.circular(30)
                                                  //      height: 101,
                                                    //    width: 101,
                                                        // decoration: BoxDecoration(
                                                        //   color: Color(0xFFEE9E8E),
                                                          //      image: DecorationImage(
                                                    //  image: AssetImage("assets/4.png"
                                
                                                        //       ),
                                                       //    fit:BoxFit.cover
                                                         //     ),
                                                         //     shape: BoxShape.circle,
                                                        //   borderRadius: BorderRadius.circular(16)
                                                     ),
                                                           
                                                         child: Column(
                                                          children: [
                                                          //  SizedBox(width: 20,),
                                                            Column(
                                                              children: [

                                                                  SizedBox(height: 20,),
                                                                
                                                                  
                                                                  Row(
                                                                    children: [
                                                                          Icon(Icons.work,color:  Color(0xFFEE9E8E),),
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
                                                                      Icon(Icons.location_city,color:  Color(0xFFEE9E8E),),
                                                                     SizedBox(width: 20,),
                                                                 Text(snapshot.data!.docs[index]['city'],
                                                                   style: GoogleFonts.ubuntu(
                                                                  color:  Color(0xFF190933),
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                                 ),),
                                                                    ],
                                                                  ),
                                                                   ],
                                                             ),
                                                               
                                                       
                                                              
                                                          ]
                                                          
                                                          ),
                                                      )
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
            return Container();
          }
                }
                )
                ,),
            ]
                ),
           
            ),
        
        )
       
       
    
    
        );
                    
              
         
        
  }
  
 
  }
