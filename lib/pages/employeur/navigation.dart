
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/choix.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/employeur/test.dart';
import 'package:stagepfe/pages/etudiant/classebuilder.dart';
import 'package:stagepfe/pages/employeur/addoffer.dart';

import 'package:stagepfe/pages/employeur/classebuilderoff.dart';
import 'package:stagepfe/pages/employeur/historique.dart';
import 'package:stagepfe/pages/employeur/profilof.dart';
import 'package:stagepfe/pages/ff.dart';

import 'package:stagepfe/pages/homee.dart';
import 'package:stagepfe/pages/liste3.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';

import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/profile.dart';
import 'package:validators/validators.dart';

import 'Home_off.dart';
import 'home_emp.dart';
import 'listEtudient.dart';
import 'message/chathome1.dart';

  final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;

class navigation extends StatefulWidget {
  navigation({super.key});
  User offreur = _firebaseAuth.currentUser!;

  @override
  State<navigation> createState() => _navigationState();
}

class _navigationState extends State<navigation> {
  late KFDrawerController drawerController;

  @override
  void initState(){
    super.initState();
    drawerController = KFDrawerController(
      initialPage: ClassBuilder2.fromString("homE"),
      items: [

        
          
        KFDrawerItem.initWithPage(
          text: Text("Home",style:GoogleFonts.ubuntu(color: Colors.white,
          fontSize: 20),),
          icon: Icon(Icons.home,color: Colors.white,),
          page: homE(),
        ),
         
       
        
          KFDrawerItem.initWithPage(
          text: Text("Demands",style:GoogleFonts.ubuntu(color: Colors.white,
          fontSize: 20),),
          icon: Icon(Icons.people_alt,color: Colors.white,),
          page: homeclient(),
        ),
         KFDrawerItem.initWithPage(
          text: Text("Messages",style:GoogleFonts.ubuntu(color: Colors.white,
          fontSize: 20),),
          icon: Icon(Icons.message,color: Colors.white,),
          page: chatHomeScreen1(),
        ),
         KFDrawerItem.initWithPage(
          text: Text("Profile",style:GoogleFonts.ubuntu(color: Colors.white,
          fontSize: 20),),
          icon: Icon(Icons.person,color: Colors.white,),
          page: profilof(),
        )

      ]
      );
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body:  StreamBuilder(
              stream: FirebaseFirestore.instance
              .collection("offreur")
              .doc(widget.offreur.uid)
              .snapshots(),
              builder: (context, AsyncSnapshot snapshot){
                if(snapshot.hasData){ 

                 return  Container(
                   child: KFDrawer(
                                 menuPadding: EdgeInsets.only(left: 10),
                             
                                 controller: drawerController,
                   decoration: BoxDecoration(
                   gradient: LinearGradient(colors: [
                     Color(0xFF190933),
                    Color(0xFFEE9E8E),
                    Color(0xFFFFDBC3),
                    Color(0xFFFFF5E0),
                               ],
                                begin: Alignment.topRight,
                                 end: Alignment.bottomLeft,
                               )),
                                 header: Padding(
                                padding: EdgeInsets.only(left: 100,
                                top:50),
                                child: Align(
                                 child: Padding(
                    padding: const EdgeInsets.only(right: 170),
                    child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 16.0),
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: Column(  
                    children: [
                        Container(
                       height: 60,
                        width: 60,
                       decoration: BoxDecoration(
                          color:  Color(0xFFFFDBC3),
                            borderRadius: BorderRadius.circular(25),
                                   image: DecorationImage(
                                    image: AssetImage("assets/person.png"),
                                       fit: BoxFit.cover
                           )
                             ),
                        ),
                                
                                 Column(
                                   children: [
                                     Text(snapshot.data!["nom"],style: GoogleFonts.ubuntu(
                                        fontWeight: FontWeight.w500,
                                      color:  Color(0xFF190933),
                                     ),),
                                     SizedBox(height: 30,),

                                   ],
                                 ),
                                 // Text("bienvenue")
                       ],
                                
                    ),
                        ),
                           
                     ),
                                ),
                                 ),
                    footer:KFDrawerItem(
                    text:Text("logout",style:GoogleFonts.ubuntu(color: Color(0xFF190933),
                        fontSize: 20),
                        ),
                        onPressed: ()async {
                          await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => choix()),
                    (route) => false);
                        },
                        icon: Icon(Icons.logout),
                       // icon: Icon(Icons.home,color: Colors.white,),
                        ),
                      ),
                 );
                }
                else{
                  return Container(color: Colors.white,);
                }

                },
             
             
            ),
          );
     
                 
                   
  }
}