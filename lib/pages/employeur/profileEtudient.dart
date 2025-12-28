import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/employeur/deleteoffre.dart';
import 'package:stagepfe/pages/etudiant/profile.dart';
import 'package:stagepfe/services/service_student.dart';

import 'message/chat1.dart';
import 'notage.dart';


FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
ServStudent _ServEtudient2 = ServStudent();

class ProfilePageEtudient extends StatefulWidget {
  User etudient = _firebaseAuth.currentUser!;
 final String nameStudent;

 final String phone;
 final String email;
  final String namerating;
  final String uid;
  //final String phone;
 ProfilePageEtudient({ 
 required this.nameStudent,
 required this.namerating,
 required this.phone,
 required this.email,
 required this.uid, 

 //required this.phone,
 
   }) ;

  @override
  State<ProfilePageEtudient> createState() => _ProfilePageEtudientState();
}

class _ProfilePageEtudientState extends State<ProfilePageEtudient> {
  final double coverHeight = 280;
  final double profileHeight = 40;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Profile ${widget.nameStudent}",style: GoogleFonts.ubuntu(color: Colors.white,
        fontSize: 20)),
        centerTitle: true,
        backgroundColor:    Color(0xFFEE9E8E),
        
       
      ),
       backgroundColor:  Color(0xFFFFF5E0),
      body:  Column(
        children: [
       

        SizedBox(height: 70,),
        Expanded(
          child: ListView(
            physics: BouncingScrollPhysics(),
        children: [
          Stack(
            children:[
              SizedBox(height: 30,),
              Center(
                child: Container(
                 height: 150,
                                         width: 150,
                                 
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEE9E8E),
                                  image: DecorationImage(
                                  image: AssetImage("assets/pfe.png"
                                
                                  ),
                                   fit:BoxFit.cover
                                 ),
                                  shape: BoxShape.circle
                                 ),
                
                          ),
              ),
            
   Padding(
     padding: const EdgeInsets.only(left: 70,top: 150),
     
       child: Column(
     
            children: [
            SizedBox(height: 30,),
              Row(
                children: [
                   SizedBox(width: 30,),
                  Icon(Icons.person,size: 25,color:  Color(0xFFEE9E8E),),
                  SizedBox(width: 15,),
                  Text("${widget.nameStudent}"
                   ,
                    style: TextStyle(color:Color(0xFF190933),fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ],
              ),
             
             SizedBox(height: 15,),
              Row(
                children: [
                  SizedBox(width: 30,),
                  Icon(Icons.email,size: 25,color:Color(0xFFEE9E8E),),
                  SizedBox(width: 15,),
                  Text(
                    "${widget.email}",
                    style: TextStyle(color:Color(0xFF190933),fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                ],
              ),
              SizedBox(height: 15,),
               Row(
                children: [
                  SizedBox(width: 30,),
                  Icon(Icons.phone,size: 25,color: Color(0xFFEE9E8E),),
                  SizedBox(width: 15,),
                  Text(
                    "${widget.phone}",
                   style: TextStyle(color:Color(0xFF190933),fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                ],
              ),
         
            ],
          ),
     ),
          
            ] 
        
          ),
         const  SizedBox(height: 24),
          

            //  Padding(
                  //  padding: const EdgeInsets.symmetric(horizontal:100),
                   // child: Container(
                    //  height:54,
                    //  width: 20,
                   //   decoration: BoxDecoration(
                   //   color: Colors.transparent
                       
                  //    ),

        // child:  
         IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
      MaterialButton(
        padding: EdgeInsets.symmetric(vertical: 4),
        onPressed: () {},
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
        
                  IconButton(icon:Icon(Icons.messenger, color: Color.fromARGB(255, 136, 193, 199), size:35),
                  onPressed: () {
                    Navigator.push(
                                        context,
                               MaterialPageRoute(
                    builder: (context) => Chatclient(
                      currentUser1: widget.etudient,
                       friendId1: widget.uid,
                        friendName1: widget.nameStudent,
                        email:widget.email,
                        phone:widget.phone,
                        namerating:widget.namerating,
                        )));
                  },
                  ),
                    SizedBox(height:3),
            Text(
            "Message",
             style: TextStyle(fontWeight: FontWeight.bold,color:Color.fromARGB(255, 136, 193, 199) ),
            ),
                
          

   
          ],
        
         
        ),
      ),
          ]
        ),
       ),
        ] 
           ) 
           )
          ]),
        
          // )
          // ])

      );
    
    
  }
}