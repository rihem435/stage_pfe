import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/choix.dart';
import 'package:stagepfe/pages/etudiant/editprofile_etudiant.dart';
import 'package:stagepfe/pages/employeur/editoff.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'affichenoteemp.dart';
import 'affichenoteemp.dart';
import 'package:stagepfe/services/service_offreur.dart';

  ServOffreur __authServiceServOffreur = ServOffreur();
 final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;

final loginkeycl = GlobalKey<FormState>();
TextEditingController emailrctr = TextEditingController();
TextEditingController passwordrctr = TextEditingController();
class profilof extends  KFDrawerContent {
  
  User offreur = _firebaseAuth.currentUser!;

  @override
  State<profilof> createState() => _prState();
}

class _prState extends State<profilof> {
   bool isemailcorrect = false;
   bool ispasswordcorrect = false;
   bool isVisible = true;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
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
              child: Text('Profile',style: GoogleFonts.ubuntu(
                                                  color: Colors.white,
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
                    MaterialPageRoute(builder: (context) => loginof()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
        body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection("offreur")
              .doc(widget.offreur.uid)
              .snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return Stack(
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 18, vertical: 34),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: height * 0.5,
                            child:
                                LayoutBuilder(builder: (context, constraints) {
                              double innerHeight = constraints.maxHeight;
                              double innerWidth = constraints.maxWidth;
                              return Stack(
                                fit: StackFit.expand,
                                children: [
                                  Positioned(
                                      top: 20,
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      height: innerHeight * 0.65,
                                      width: innerWidth * 0.60,
                                      decoration: BoxDecoration(
                                          boxShadow: [
                  BoxShadow(
                      color: Color(0xFF190933),
                      offset: Offset(-7, -7),
                      blurRadius: 20),
                       BoxShadow(
                      color: Color(0xFFEE9E8E),
                      offset: Offset(7, 7),
                      blurRadius: 20)
                 
                ],
                                        borderRadius: BorderRadius.circular(30),
                                        color:Color(0xFFFFDBC3),
                                      ),
                                      child: Column(
                                        children: [
                                          SizedBox(height: 70,),
                                          
                                          Row(
                                            children: [
                                               SizedBox(width: 145,),
                                              Text(
                                                snapshot.data!['nom'],
                                                style: GoogleFonts.ubuntu(
                                                  color:  Color(0xFF190933),
                                                  fontSize: 25,
                                                ),
                                              ),
                                               SizedBox(width: 4,),
                                               IconButton(
                                  onPressed: ()  {
           
                                   Navigator.push(
                                                context,
                                MaterialPageRoute(builder: (context) => ratingaffiche1()),
                                      );
              },
              icon: Icon(Icons.star_outlined,size: 35,color:Colors.amber),),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 20,
                                          ),
                                             Row(
                                            children: [
                                              SizedBox(width: 150,),
                                              Icon(Icons.phone,color:  Color(0xFF190933),),
                                              SizedBox(width: 10,),
                                              Text(
                                                snapshot.data!['phone'],
                                                style: GoogleFonts.ubuntu(
                                                  color:  Color(0xFFEE9E8E),
                                                  fontSize: 25,
                                                ),
                                              ),
                                            ],
                                          ),
                                             SizedBox(
                                            height: 60,
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(width: 20,),
                                              Icon(Icons.email,color: Color(0xFF190933) ,),
                                              SizedBox(width: 10,),
                                              Text(
                                                snapshot.data!['email'],
                                                style: GoogleFonts.ubuntu(
                                                  color:  Color(0xFFEE9E8E),
                                                  fontSize: 23,
                                                ),
                                              ),
                                            ],
                                          ),
                                           SizedBox(
                                            height: 10,
                                          ),
                                       
                                           SizedBox(
                                            height: 0,
                                          ),
                                           SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(width: 20,),
                                              Icon(Icons.location_city,color:  Color(0xFF190933),),
                                              SizedBox(width: 10,),
                                              Text(
                                                snapshot.data!['city'],
                                                style: GoogleFonts.ubuntu(
                                                  color:  Color(0xFFEE9E8E),
                                                  fontSize: 25,
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 60,
                                    left: 0,
                                    right: 220,
                                    child: Center(
                                   child:  Container(
                                        height: 130,
                                         width: 130,
                                 
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEE9E8E),
                                  image: DecorationImage(
                                  image: AssetImage("assets/person.png"
                                
                                  ),
                                   fit:BoxFit.cover
                                 ),
                                  shape: BoxShape.circle
                                 ),
                                 )
                                    ),
                                  )
                                ],
                              );
                            }),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Positioned(
                            top: 210,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Container(
                                    height: 100,
                                    width: 220,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      //  boxShadow: [
                                        //  BoxShadow(
                                          //  color: Color(0xFFFFDBC3),
                                         //   offset: Offset(20, 20),
                                           // blurRadius: 50,
                                       //   ),
                                         // BoxShadow(
                                           //   color:  Color(0xFFFFDBC3),
                                             // offset: Offset(-20, -20),
                                           //   blurRadius: 50),
                                     ///   ],
                                        //borderRadius: BorderRadius.circular(15),
                                    //    gradient: LinearGradient(
                                        //  colors: [
                                       //     Color(0xFFEE9E8E),
                                         //   Color(0xFF190933),
                                            //Color(0xFFFFDBC3),
                                            // Color(0xFFFFF5E0),
                                      //    ],
                                        //  begin: Alignment.topLeft,
                                          //end: Alignment.bottomRight,
                                      //  )
                                        ),
                                    child: CupertinoButton(
                                        child: Row(
                                          children: [
                                            Container(
                                               height: 50,
                                              width: 50,
                                              decoration: BoxDecoration(
                                                 color: Color(0xFFFFDBC3),
                                                shape: BoxShape.circle
                                              ),
                                              child: Icon(
                                                Icons.edit,
                                                color:Color(0xFF190933),size: 25,
                                              ),
                                            ),
                                            SizedBox(width: 15,),
                                            Text(
                                              'Modify',
                                              style: GoogleFonts.ubuntu(
                                                  color:  Color(0xFFEE9E8E),
                                                  fontSize: 26),
                                            ),
                                          ],
                                        ),
                                        onPressed: () {
                                           Navigator.push(context,
                    MaterialPageRoute(builder: (context) => editof()),
                    );
                                        }),
                                  ),
                                ),
                                 Positioned(
                            top: 210,
                            child: Column(
                              children: [
                               
                              
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Container(
                                    height: 120,
                                    width: 220,
                                    decoration: BoxDecoration(
                                     //   boxShadow: [
                                       //   BoxShadow(
                                         //   color:  Color(0xFFEE9E8E),
                                           // offset: Offset(20, 20),
                                        //    blurRadius: 50,
                                        //  ),
                                        //  BoxShadow(
                                         //     color: Color(0xFFFFDBC3),
                                          //    offset: Offset(-20, -20),
                                            //  blurRadius: 50),
                                      //  ],
                                      //  borderRadius: BorderRadius.circular(15),
                                      //  gradient: LinearGradient(
                                      //    colors: [
                                      //   Color(0xFFEE9E8E),
                                      //   Color(0xFF190933),
                                            //Color(0xFFFFDBC3),
                                            // Color(0xFFFFF5E0),
                                       //   ],
                                       //   begin: Alignment.topLeft,
                                       //   end: Alignment.bottomRight,
                                     //   )
                                        ),
                                    child: CupertinoButton(
                                        child: Row(
                                          children: [
                                            Container(
                                               height: 50,
                                              width: 50,
                                              decoration: BoxDecoration(
                                                 color: Color(0xFFFFDBC3),
                                                shape: BoxShape.circle
                                              ),
                                              child: Icon(
                                                Icons.person_remove,
                                                color: Color(0xFF190933),
                                                size: 28,
                                              ),
                                            ),
                                            SizedBox(width: 15,),
                                            Text(
                                              'Deactivate',
                                              style: GoogleFonts.ubuntu(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 23),
                                            ),
                                          ],
                                        ),
                                        onPressed: () 
                                        {
                                         bool _isVisible = false;
                                         showModalBottomSheet(
                                          isScrollControlled: true,
                                            shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(20)
                                          ),
                                          ) ,  
                                          context: context,
                                           builder:((context) => SingleChildScrollView(
                                            child: Container(
                                              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Form(
                                                    key: loginkeycl,
                                                    child: Column(
                                                      children: [
                                                        SizedBox(height: 40,),
                                                         Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Container(
                      height: 70,
                      child: TextFormField(
                        controller: emailrctr,
                        onChanged: (value) {
                          setState(() {
                            isemailcorrect = RegExp(r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$").hasMatch(value);
                          });
                        },
                        validator: (value) {
                          if(value!.isEmpty){
                            return"Mail cannot empty";
                          }
                         if(!RegExp(r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$").hasMatch(value)
                          ) {
                             return"please enter valid mail";
                         
                         }
                                  return null;
                        },
                        style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                            //fontWeight: FontWeight.w100
                        ),
                        decoration: InputDecoration(
                          labelText: "Email",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                          hintText: "User@gmail.com",
                          hintStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFFFDBC3)
                          ),
                          prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.email,
                              color:Colors.white,
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                          suffixIcon:isemailcorrect ==false?
                  Icon(Icons.tab,color:Colors.transparent):
                   Icon(Icons.done,color:Colors.transparent),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color(0xFF190933),
                              width: 3
                              )
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                               color: isemailcorrect ==false?
                              Colors.red :
                               Colors.green,
                              )
                        ),
                         border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                          errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 221, 21, 7),
                              width: 3
                              )
                          ),
                      ),
                    )),
                  ),
                   SizedBox(height: 20,),
              
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Container(
                      height: 75,
                   
                      child: TextFormField(
                        obscureText: isVisible,
                        controller: passwordrctr,
                         onChanged: (value) {
                          setState(() {
                           ispasswordcorrect = RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value);
                          });
                        },
                         validator: (value) {
                          if(value!.isEmpty){
                            return"passwored cannot be empty";
                          }
                         if(!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value)
                          ) {
                             return"please enter correct password";
                         
                         }
                            return null;
                        },
                        style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                            //fontWeight: FontWeight.w100
                        ),
                          
                        decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                          hintText: "enter password",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                          prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.lock,
                              color:Colors.white,
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                              
                            ),
                          ),
                          
                          suffixIcon: IconButton(onPressed: () {
                            setState(() {
                              isVisible=! isVisible;
                            });
                            
                          },
                          icon: isVisible?
                           Icon(Icons.visibility_off,color: Color.fromARGB(255, 241, 158, 230),):
                           Icon(Icons.visibility,color: Color.fromARGB(255, 241, 158, 230),),
                          ),
                          
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color(0xFF190933), 
                              width: 3
                              ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                               color: ispasswordcorrect ==false?
                              Colors.red :
                               Colors.green,
                              )
                        ),
                         border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 245, 8, 233),
                              width: 3
                              )
                          ),
                          errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 25, 221, 7),
                              width: 3
                              )
                          ),
                      ),
                      
                    ),     
                    ),
                    
                  ),
                    SizedBox(height: 20,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Container(
                      height: 70,
                      width: 300,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color:   Color(0xFFFFDBC3),
                            offset: Offset(20, 20),
                            blurRadius: 50,
                          ),
                          BoxShadow(
                            color:  Color(0xFFFFDBC3),
                            offset: Offset(-20, -20),
                            blurRadius: 50
                          ),
                        ],
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(colors: [
                           
                           Color(0xFFEE9E8E),
                            Color(0xFF190933),
                           //Color(0xFFFFDBC3),
                          // Color(0xFFFFF5E0), 
                        ])
                      ),
                      child: CupertinoButton(
                        child: Text('Deactivate',style: GoogleFonts.ubuntu(
                          color: Colors.white,
                          fontSize: 16
                        ),),
                        onPressed: () async { 
                          if(loginkeycl.currentState!.validate()){
                           __authServiceServOffreur.deleteUserAccount(emailrctr.text.trim(),
                            passwordrctr.text.trim());
                            __authServiceServOffreur.deleteBoss(_firebaseAuth.currentUser!.uid).then(
                              (value) => Navigator.pushReplacement(context,CupertinoPageRoute (
                                builder: ((context) => choix()) )));
                          }
                        }
                        ),
                       ),
                    ), 

                                                      ],
                                                    ))
                                                ],

                                              ),
                                            ),
                                           ))
                                           );
                                                                                                
                                        }),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                 ] )
              ))],
              );
            } else {
              return Container(
                color: Colors.white,
              );
            }
          },
        ));
  }
}
