

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/employeur/deleteoffre.dart';
import 'package:stagepfe/pages/etudiant/profile.dart';
import 'package:stagepfe/services/service_student.dart';

import 'noteétudiant.dart';




FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
ServStudent _ServEtudient2 = ServStudent();

class Profilenotageemp extends StatefulWidget {
  User etudient = _firebaseAuth.currentUser!;
 final String nameemp;
 final String namerating;
 final String phone;

 final String email;
  final String uid;
  
Profilenotageemp({ 
 required this.nameemp,
 required this.namerating,

 required this.phone ,
 required this.email,
 required this.uid, 


 
   }) ;

  @override
  State<Profilenotageemp> createState() => _ProfilenotageempState();
}

class _ProfilenotageempState extends State<Profilenotageemp> {
  final double coverHeight = 280;
  final double profileHeight = 40;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Profile ${widget.nameemp}",style: GoogleFonts.ubuntu(color: Colors.white,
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
                                  image: AssetImage("assets/affaire2.png"
                                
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
                   SizedBox(width: 20,),
                  Icon(Icons.person,size: 25,color:  Color(0xFFEE9E8E),),
                  SizedBox(width: 15,),
                  Text("${widget.nameemp}"
                   ,
                    style: TextStyle(color:Color(0xFF190933),fontWeight: FontWeight.bold, fontSize: 28),
                  ),
                ],
              ),
             
             SizedBox(height: 15,),
              Row(
                children: [
                  SizedBox(width: 20,),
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
                  SizedBox(width: 20,),
                  Icon(Icons.phone,size: 25,color: Color(0xFFEE9E8E),),
                  SizedBox(width: 15,),
                  Text(
                    "${widget.phone}"
                    ,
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
        
                  
             
                  Row(
                    children: [
                      SizedBox(width: 2,),
                      IconButton(icon:Icon(Icons.star, color: Colors.amber, size:55),
                      onPressed: () {
                          showDialog(context: context, builder: (context) => RatingScreen1(itemId: widget.nameemp, namerating: widget.namerating, uidrating: widget.uid,)); 
                      },
                      ),
                    ],
                  ),
                    SizedBox(height:20),
            Row(
              children: [
                SizedBox(width: 15,),
                Text(
                "Star",
                 style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color:Color(0xFF190933) ),
                ),
              ],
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