import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/editprofile_etudiant.dart';
import 'package:stagepfe/pages/home.dart';

final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;

 class profil2 extends KFDrawerContent{ 
  
 User user = _firebaseAuth.currentUser!;
  @override
  
  State<profil2> createState() => _profil2State();}

class _profil2State extends State<profil2> {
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
              padding: const EdgeInsets.all(90),
              child: Text('Profil'),
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => home()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
                 backgroundColor: Color(0xFFFFDBC3),
               body : StreamBuilder(
                stream: FirebaseFirestore.instance
               .collection("etudiant")
               .doc(widget.user.uid)
               .snapshots(),
              builder: (context, AsyncSnapshot snapshot) {
              if(snapshot.hasData){ 
     return 
     Column(
           children: [
    SizedBox(height: 40,),
    Center(child: 
    SizedBox( height: 115,width: 115,
    child: Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
       children: [
         CircleAvatar(
          backgroundImage: AssetImage("assets/ouma.png"),
          backgroundColor: Color(0xFFEE9E8E),),
          
          Positioned(right: -16,        
           bottom: 0, 
           child: SizedBox(          
            height: 46,          
            width: 46,          
            child: TextButton(          
               style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                   side: BorderSide(color: Colors.white),
                  ),
                  backgroundColor: Color(0xFFF5F6F9),
                   ),
                   onPressed: () {},
                   child: Icon(Icons.add),
                    ),),), ], ) ),  ),    
                   
                       
                     SizedBox(height: 40,),  
                       Center(
                         child: Padding(     padding: const EdgeInsets.only(right: 300),
                  child: Text(snapshot.data!['name'],style: GoogleFonts.ubuntu(  
                 fontSize: 20,    
                color: Color(0xFFEE9E8E),   
                  ),),    ),
                       ),     
              
       SizedBox(height: 20,),   
        Center(
          child: Padding(     padding: const EdgeInsets.only(right: 300),    
            child: Text(snapshot.data!['email'],style: GoogleFonts.ubuntu( 
            fontSize: 20,  
            color: Color(0xFFEE9E8E), 
           ),),    ),
        ),    
          
     SizedBox(height: 20,),  
                Padding(     padding: const EdgeInsets.only(right: 300),   
     child: Text(snapshot.data!['phone'],style: GoogleFonts.ubuntu(     
                  fontSize: 20,      
             color: Color(0xFFEE9E8E),   
                      ),),    ),    
                  
                         SizedBox(height: 20,), 
                          Padding( padding: const EdgeInsets.only(left: 300,
                          top: 20,  ),      
                           child:Container(    
                           height: 70, 
                           width: 90,    
                             child: TextButton(    
                             style: TextButton.styleFrom(
                                 shape: RoundedRectangleBorder(      
                                borderRadius: BorderRadius.circular(50), 
                                 side: BorderSide(color: Colors.white),           
                                      ), 
                                   backgroundColor: Color(0xFFF5F6F9),        
                                    ),         
                                  onPressed: () {
                                    Navigator.push(context,
                    MaterialPageRoute(builder: (context) => edit()),
                    );
                                           },           
                              child: Text("Edit"),
                             
                         )          ),

         )]);
         }
         else{
                 return Container(color: Colors.white,);
                }
                },



          ),
          );
         }
      }
