
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/choix.dart';
import 'package:stagepfe/pages/employeur/addoffer.dart';
import 'package:stagepfe/pages/employeur/forgetemp.dart';
import 'package:stagepfe/pages/employeur/home_emp.dart';
import 'package:stagepfe/pages/employeur/listEtudient.dart';
import 'package:stagepfe/pages/employeur/navigation.dart';
import 'package:stagepfe/pages/employeur/profileEtudient.dart';
import 'package:stagepfe/pages/employeur/profilof.dart';
import 'package:stagepfe/pages/employeur/welcomeemp.dart';
import 'package:stagepfe/pages/exp.dart';
import 'package:stagepfe/pages/fet.dart';
import 'package:stagepfe/pages/fet2.dart';
import 'package:stagepfe/pages/img.dart';
import 'package:stagepfe/pages/etudiant/offres_kairouan_s.dart';
import 'package:stagepfe/pages/etudiant/forget.dart';
import 'package:stagepfe/pages/liste3.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';

import 'package:stagepfe/pages/etudiant/navigation3.dart';
import 'package:stagepfe/pages/employeur/registeroffreur.dart';



import 'package:stagepfe/services/service_offreur.dart';

import 'demandes.dart';
import 'exemple.dart';

ServOffreur _authServiceOffreur = ServOffreur();
 final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;

final loginkeycl = GlobalKey<FormState>();
TextEditingController emailrctr = TextEditingController();
TextEditingController passwordrctr = TextEditingController();
class loginof extends StatefulWidget {
  const loginof({super.key});

  @override
  State<loginof> createState() => _loginofState();
}

class _loginofState extends State<loginof> {
  bool isVisible = true;
  bool isemailcorrect = false;
   bool ispasswordcorrect = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:   Color(0xFFFFF5E0),
      body: Stack(children: [
        
         Positioned(
         // height: 10,
        left: 40,
          top:20,
          child: Container(
            height: 90,
            width:90,
        
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                   Color(0xFFEE9E8E),
                   Color(0xFF190933),
                ],
              ),
              shape: BoxShape.circle
            ),
          ) ,
          ),
       
       
        Positioned(
         // height: 10,
          left: -60,
          top:-90,  
          
          child: Container(
            height: 190,
            width: 190,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                   Color(0xFFEE9E8E),
                   Color(0xFF190933),
                ],
              ),
              shape: BoxShape.circle
            ),
          ) ,
          ),
           Padding(
          padding: const EdgeInsets.only(
            top: 150,
            left:100
          ),
          child: Column(
            children: [
              Text("Welcome!", style: GoogleFonts.ubuntu(
                color:Color(0xFFEE9E8E),
                fontSize: 40,
                fontWeight: FontWeight.w400,
              ),)
            ],
          ),
        ),
        //  SizedBox(height: 400,),
        
          SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Form(
              key: loginkeycl,
              child:Column(
                children: [
                SizedBox(height: 250,),
              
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
                
                  
                   SizedBox(height: 40,),
              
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
                              color:Color.fromARGB(255, 221, 21, 7),
                              width: 3
                              )
                          ),
                      ),
                      
                    ),     
                    ),
                    
                  ),
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 200),
                      child: TextButton(
                        child:Text('Forgot Password?', style: GoogleFonts.ubuntu(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                          decoration: TextDecoration.underline
                        ),
                        ),
                        onPressed: () {
                           Navigator.push(context, MaterialPageRoute(builder:(context) =>forgetemp()));
                          
                        },
                      
                          )
                         ),
                   
                    ),
                   
                  SizedBox(height: 40,),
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
                        child: Text('Login',style: GoogleFonts.ubuntu(
                          color: Colors.white,
                          fontSize: 16
                        ),),
                        onPressed: () async { 
                          if(loginkeycl.currentState!.validate()){
                           dynamic credentials = await  _authServiceOffreur.loginoffreur(
                            emailrctr.text.trim(),
                            passwordrctr.text.trim(),
                           );
                           if(credentials == null){
                            const snacKBar = SnackBar(content: Text("Email/Paswword are invalide"),
                            backgroundColor: Colors.amber,
                            );
                            ScaffoldMessenger.of(context)
                            .showSnackBar(snacKBar);
                           }else{
                               Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) =>welcomeemp ()));
                           }
                           print("******* credentials $credentials");
                          }
                         },
                        ),
                       ),
                    ), 
                     Row(
                      children: [
                        Container(
                   child: Padding(padding: const EdgeInsets.only(left: 65),
                          child: Text("Don't have an account?",style: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                              fontSize: 20,
                          ),),),

                        ),
                        Container(
                          child: Padding(padding: const EdgeInsets.only(left: 10),
                          child: TextButton(child: Text('Sign up',style: GoogleFonts.ubuntu(
                            color:Color(0xFF190933),
                              fontSize: 20,
                          ),), onPressed: () {  Navigator.push(context, MaterialPageRoute(builder:(context) =>registeroff())); },)
                          ),
                        )
                      ],
                    ),      
                ],
              )),
          ),
      ]
       ),
       
        ); 
        
    

    
  }
}
              
              
              
 