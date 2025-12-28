import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:stagepfe/services/service_student.dart';


import 'message/chat.dart';
import 'noteétudiant.dart';


FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
ServStudent _ServStudent = ServStudent();
User client = _firebaseAuth.currentUser!;
class ProfilePage extends StatefulWidget {
  User client = _firebaseAuth.currentUser!;
    final String namerating;
  final String name;
   final String phone;
  final String email;
  final String uid;
 ProfilePage({ 
 required this.name,
   required this.namerating,
 required this.phone,
 required this.email,
 required this.uid, 
// required this.phone,
  //required nameOffre,
   //required nameStudent,
 
   }) ;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final double coverHeight = 280;
  final double profileHeight = 40;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      appBar: AppBar(
        title: Text("Profile ${widget.name}",style: GoogleFonts.ubuntu(color: Colors.white,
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
                                  image: AssetImage("assets/afaire2.png"
                                
                                  ),
                                   fit:BoxFit.cover
                                 ),
                                  shape: BoxShape.circle
                                 ),
                
                          ),
              ),

    
         
  //  const SizedBox(height: 24),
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
                Text("${widget.name}"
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
          ],
        ),
    ),
       ] 
        
          ),
      const SizedBox(height: 24),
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
            IconButton(icon:Icon(Icons.message, color: Color.fromARGB(255, 136, 193, 199), size:30),
            onPressed: () {
              Navigator.push(
                                  context,
                         MaterialPageRoute(
              builder: (context) => ChatEtudient(
                currentUser: widget.client,
                 friendId: widget.uid,
                  friendName: widget.name, 
                        email:widget.email,
                        phone:widget.phone,
                        namerating:widget.namerating, )));
            },
            ),
            SizedBox(height: 2),
            Text(
              "Message",
              style: TextStyle(fontWeight: FontWeight.bold,color:Color.fromARGB(255, 136, 193, 199) ),
            ),
                   
           SizedBox(height: 20,),
             
                  IconButton(icon:Icon(Icons.star, color: Color.fromARGB(255, 136, 193, 199), size:35),
                  onPressed: () {
                      showDialog(context: context, builder: (context) => RatingScreen1(itemId: widget.name,namerating: widget.namerating, uidrating: widget.uid,)); 
                  },
                  ),
                    
          ],
        ),
      ),
     
     
     
          ]
        ),
       ),
      
      
     
       

      ]
      ),
        ),
        
      ]
      ),
    
    );
  }
}