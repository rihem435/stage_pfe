
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/profileClient.dart';
import '../../services/service_student.dart';

ServStudent _authServiceStudent =ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;



final _regisKey = GlobalKey<FormState>();
class homeEtudient1 extends  KFDrawerContent {
   homeEtudient1();
User docteur = _firebaseAuth.currentUser!;
  @override
  State<homeEtudient1> createState() => _homeEtudient1State();
}

class _homeEtudient1State extends State<homeEtudient1> {
 
   
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Color(0xFF73A065),
        
        automaticallyImplyLeading: false,
       
                 
      shadowColor: Color(0xFF152324),),
      body:  
        StreamBuilder(
         stream: FirebaseFirestore.instance
            .collection('student')
            .doc(widget.docteur.uid)
            .snapshots(),
          builder: (context, snapshot) {
             if (snapshot.hasData){
                 var namerating = snapshot.data!["name"];
            
            return Container(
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
            .collection('offreur')
            .snapshots(),
            builder: (context, snapshot) {
              if(snapshot.hasData){
                return  ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder:(context, index) {
                  
              
                                                  return Padding(
                                                    padding: const EdgeInsets.only(bottom: 10),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                           
                                                     Navigator.push(
                                  context, MaterialPageRoute(builder: (_) => ProfilePage(
                                    
                                    email: snapshot.data!.docs[index]['email'],
                                    namerating:namerating, 
                                    name: snapshot.data!.docs[index]['nom'],
                                     uid:snapshot.data!.docs[index]['uid'],
                                     phone: snapshot.data!.docs[index]['phone'] ,
                                    )));
                                                     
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
                  
                                   Color(0xFFFFBA5F),
                                    Color(0xFFFFBA5F),
                
                                            ]
                                          ),
                                                            borderRadius: BorderRadius.circular(16)
                                                          ),
                                                          
                                                 height:100,
                                                 width: 700,
                                                 margin: EdgeInsets.all(10),
                                                
                                                 child:Row(
                                                        children: [
                                                         SizedBox(width: 20,),
                                                          Container(
                                                            
                                                             height:100,
                                                             width: 315,
                                                             decoration: BoxDecoration(
                                                              
                                                               borderRadius: BorderRadius.circular(16)
                                                             ),
                                                             child: Column(
                                                              children: [
                                                                SizedBox(height: 20,),
                                                                 Row(
                                                                  children: [
                                                                    
                                                                    
                                                                      
                                                                      Text(snapshot.data!.docs[index]['nom'],
                                                                       style: GoogleFonts.ubuntu(
                                                                      color: Colors.white,
                                                                      fontSize: 18,
                                                                      fontWeight: FontWeight.w500
                                                                     ),),
                                                                       
                                                                        
                                                                  ],
                                                                 ),
                                                                 SizedBox(height: 12,),
                                                                 Row(
                                                                  children: [
                                                                     Text(snapshot.data!.docs[index]['email'],
                                                                       style: GoogleFonts.ubuntu(
                                                                      color: Colors.white,
                                                                      fontSize: 18,
                                                                      fontWeight: FontWeight.w500
                                                                     ),),
                                                                  
                                                                     
                                                                   
                                                                  ],
                                                                 )
              
                                                              ]),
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
            
            );
             }else{
              return Container(color: Colors.white,);
             }
          }
        )
       
       
    
    
        );
                    
              
         
        
  }
}