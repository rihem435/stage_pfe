import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:kf_drawer/kf_drawer.dart';

import 'package:stagepfe/pages/liste3.dart';

import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offres_kairouan_s.dart';
import 'package:stagepfe/pages/etudiant/offres_sousse_s.dart';
import 'package:stagepfe/utils/global.dart';

import 'offre_nabeul.dart';
import 'offres_monastir.dart';

final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

class lists extends KFDrawerContent {
 
User user = _firebaseAuth.currentUser!;
  @override
  State<lists> createState() => _listsState();
}

class _listsState extends State<lists> {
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
              child: Text('Home'),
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
              icon: Icon(Icons.logout)),
              
        ],
      ),

      backgroundColor:   Color(0xFFFFDBC3),
      body: Container(
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(height: 10,),
                  SizedBox(width:20,),
                  Text("Choose your   \n        city!", style: TextStyle(color:  Color(0xFF190933), fontSize: 30)),
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/studentt.png"))
                    ),
                  )

                ],
              ),
             
              
              SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: StreamBuilder(
                  stream: FirebaseFirestore.instance
                  .collection('student')
                  .doc(widget.user.uid)
                  .snapshots(),
                   builder: (context, snapshot) {
                      if(snapshot.hasData){
                        return  Container(
                   // color: Colors.pinkAccent,
                    height:580,
                    width: 400,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20,left: 20,),
                      child: ListView(
                        children: [
                          InkWell(
                            onTap: () {
                             global.nameStudent= snapshot.data!["name"];
                              global.phone=snapshot.data!["phone"];
                              global.email=snapshot.data!["email"];
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ofkairouan()));
                            },
                            child: Container(
                              height: 200,
                              width: 120,
                              decoration: BoxDecoration(
              
                                  image: DecorationImage(
                                    image: AssetImage("assets/zarbiyak.png"
                                  
                                    ),
                                     fit:BoxFit.cover
                                   ),
                                  borderRadius: BorderRadius.circular(23),
                                   boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFFFFDBC3),
                                      offset: Offset(3, 3),
                                      blurRadius: 30,
                                    ),
                                  ]
                                 ),
                                 child: Stack(children: [
                                  Row(
                                    children: [
                                      SizedBox(width: 120,),
                                      ClipRRect(
                                        child: BackdropFilter(
                                          filter:ImageFilter.blur(
                                            sigmaX: 2,
                                            sigmaY: 2
                                          ),
                                          child: Container(
                                            height: 250,
                                            width: 240,
                                            decoration: BoxDecoration(
                                              color:  Color(0xFFFFDBC3).withOpacity(0.3),
                                                borderRadius: BorderRadius.circular(23),
              
                                            ),
                                            child: Padding(padding: EdgeInsets.only(left: 20,),
                                            child: Center(child: Text("kairouan", style: TextStyle(color:  Color(0xFF190933), fontSize: 30),),),),
                                          ),
                                           ),
                                      )
                                    ],
                                  )
                                 ]),
                           
                                       
                
                                 
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          InkWell(
                
                            onTap: () {
                              global.nameStudent= snapshot.data!["name"];
                               global.phone=snapshot.data!["phone"];
                              global.email=snapshot.data!["email"];
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ofsousse()));
                            },
                            child: Container(
                              height: 200,
                              width: 120,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                      image: AssetImage("assets/travels.png"
                                    
                                      ),
                                       fit:BoxFit.cover
                                     ),
                                  borderRadius: BorderRadius.circular(23),
                                  boxShadow: [
                                    BoxShadow(
                                      color:  Color(0xFFFFDBC3),
                                      offset: Offset(3, 3),
                                      blurRadius: 30,
                                    ),
                                  ]),
                                    child: Stack(children: [
                                  Row(
                                    children: [
                                      SizedBox(width: 120,),
                                      ClipRRect(
                                        child: BackdropFilter(
                                          filter:ImageFilter.blur(
                                            sigmaX: 2,
                                            sigmaY: 2
                                          ),
                                          child: Container(
                                            height: 250,
                                            width: 240,
                                            decoration: BoxDecoration(
                                              color:  Color(0xFFFFDBC3).withOpacity(0.3),
                                                borderRadius: BorderRadius.circular(23),
              
                                            ),
                                            child: Padding(padding: EdgeInsets.only(left: 20,),
                                            child: Center(child: Text("Sousse", style: TextStyle(color:  Color(0xFF190933), fontSize: 30),),),),
                                          ),
                                           ),
                                      )
                                    ],
                                  )
                                 ]),
                            )),
                        
                          SizedBox(
                            height: 10,
                          ),
                          InkWell(
                            onTap: () {
                              global.nameStudent= snapshot.data!["name"];
                               global.phone=snapshot.data!["phone"];
                              global.email=snapshot.data!["email"];
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ofmonastir()));
                            },
                            child: Container(
                              height: 200,
                              width: 120,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                      image: AssetImage("assets/monastir.png"
                                    
                                      ),
                                       fit:BoxFit.cover
                                     ),
                                  borderRadius: BorderRadius.circular(23),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFFFFDBC3),
                                      offset: Offset(3, 3),
                                      blurRadius: 30,
                                    ),
                                  ]),
                            child: Stack(children: [
                                  Row(
                                    children: [
                                      SizedBox(width: 120,),
                                      ClipRRect(
                                        child: BackdropFilter(
                                          filter:ImageFilter.blur(
                                            sigmaX: 2,
                                            sigmaY: 2
                                          ),
                                          child: Container(
                                            height: 250,
                                            width: 240,
                                            decoration: BoxDecoration(
                                              color:  Color(0xFFFFDBC3).withOpacity(0.3),
                                                borderRadius: BorderRadius.circular(23),
              
                                            ),
                                            child: Padding(padding: EdgeInsets.only(left: 20,),
                                            child: Center(child: Text("Monastir", style: TextStyle(color:  Color(0xFF190933), fontSize: 30),),),),
                                          ),
                                           ),
                                      )
                                    ],
                                  )
                                 ]),)),
                          SizedBox(
                            height: 10,
                          ),
                          InkWell(
                            onTap: () {
                              global.nameStudent= snapshot.data!["name"];
                              global.phone=snapshot.data!["phone"];
                              global.email=snapshot.data!["email"];
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ofnabeul()));
                            },
                            child: Container(
                              height: 200,
                              width: 120,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                      image: AssetImage("assets/nabeul.png"
                                    
                                      ),
                                       fit:BoxFit.cover
                                     ),
                                  borderRadius: BorderRadius.circular(23),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFFFFDBC3),
                                      offset: Offset(3, 3),
                                      blurRadius: 30,
                                    ),
                                  ]),
                               child: Stack(children: [
                                  Row(
                                    children: [
                                      SizedBox(width: 120,),
                                      ClipRRect(
                                        child: BackdropFilter(
                                          filter:ImageFilter.blur(
                                            sigmaX: 2,
                                            sigmaY: 2
                                          ),
                                          child: Container(
                                            height: 250,
                                            width: 240,
                                            decoration: BoxDecoration(
                                              color:  Color(0xFFFFDBC3).withOpacity(0.3),
                                                borderRadius: BorderRadius.circular(23),
              
                                            ),
                                            child: Padding(padding: EdgeInsets.only(left: 20,),
                                            child: Center(child: Text("Nabeul", style: TextStyle(color:  Color(0xFF190933), fontSize: 30),),),),
                                          ),
                                           ),
                                      )
                                    ],
                                  )
                                 ]),))
                            ])));
                      } else{
                        return Container(
                        //  height: 800,
                          color: Colors.white,
                        );
                      }
                   }
                            ),
              )
                          ]),
              )));
  }
}