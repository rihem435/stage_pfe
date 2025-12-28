import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';



final loginkeycl = GlobalKey<FormState>();
TextEditingController emailrctr = TextEditingController();

class forgetemp extends StatefulWidget {
  const forgetemp({super.key});

  @override
  State<forgetemp> createState() => _forgetempState();
}

class _forgetempState extends State<forgetemp> {
   bool isVisible = true;
  bool isemailcorrect = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor:    Color(0xFFFFF5E0),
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
            top: 160,
            left:20
          ),
          child: Column(
            children: [
              Text("Forget Password", style: GoogleFonts.ubuntu(
                color:Color(0xFFEE9E8E),
                fontSize: 40,
                fontWeight: FontWeight.w400,
              ),),
               Text("Please enter your mail!", style: GoogleFonts.ubuntu(
                color: Color(0xFF190933),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),),
             // SizedBox(height: 10,),
              


            ],
          ),
        ),
         SizedBox(height: 200,),
       
          Padding(padding: const EdgeInsets.only(
              top: 190,
              left:65
            ),
            child:
           Container(
                  height: 250,
                  width: 250,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/clé.png"))
                  ),
                )
           ),
          
          
           
        

           SingleChildScrollView(
              
              physics: BouncingScrollPhysics(),
            
              child: Form(
                key: loginkeycl,
                child:Column(
                  children: [
                  SizedBox(height: 390,),
                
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
                            color: Color.fromARGB(255, 247, 132, 109),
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
                        height: 70,
                        width: 350,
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
                          child: Text('Rest Password',style: GoogleFonts.ubuntu(
                            color: Colors.white,
                            fontSize: 16
                          ),),
                          onPressed: () async { 
                          FirebaseAuth.instance.sendPasswordResetEmail(
                            email: emailrctr.text)
                              .then((value) => Navigator.of(context).pop());
                            showDialog(context: context, 
                            builder: (context){
                              return AlertDialog(
                                content: Text("check your email please")
                              );
                            });
                           },
                          ),
                         ),
                      ),       
                  ],
                )),
            ),
       
          
         ] ,
       
        ),
    );
  }
}
