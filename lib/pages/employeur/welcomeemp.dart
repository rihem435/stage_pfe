import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/etudiant/navigation3.dart';
import 'package:stagepfe/utils/global.dart';
import '../../models/student.dart';
import '../../services/service_student.dart';
import 'navigation.dart';

ServStudent _authServiceStudent = ServStudent();
 final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;
  
  TextEditingController ConfirmepasswordC = TextEditingController();
TextEditingController  cityctr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController emailrctr = TextEditingController();
TextEditingController  phonectr= TextEditingController();
TextEditingController passwordrctr = TextEditingController();
final registerkeycl = GlobalKey<FormState>();
class welcomeemp extends StatefulWidget {
  const welcomeemp({super.key});

  @override
  State<welcomeemp> createState() => _welcomeempState();
}

class _welcomeempState extends State<welcomeemp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFFFFDBC3),
      body: Column(
        children: [
          SizedBox(height: 80,),
          Text("Welcome In Study Earn",style: GoogleFonts.pacifico(
                          color:Color(0xFF190933),
                          fontSize: 25
                        ),),
          // SizedBox(height: 5,),
          Container(
            height: 600,
            width:400,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/emp.png"))
            ),
          ),
        
       
        Padding(
          padding: const EdgeInsets.only(left: 300),
          child: CupertinoButton(
                                          child: Row(
                                            children: [
                                              Container(
                                                 height: 50,
                                                width: 50,
                                                decoration: BoxDecoration(
                                                   color: Color(0xFFEE9E8E),
                                                  shape: BoxShape.circle
                                                ),
                                                child: Icon(
                                                  Icons.arrow_forward,
                                                  color: Color(0xFF190933),
                                                  size: 28,
                                                ),
                                              ),
                                              
                                            ],
                                          ),
                                          onPressed: () 
                                          {
                                           
                             Navigator.pushReplacement(context, 
           MaterialPageRoute(builder: (context) =>navigation()) );
            
        
                          }, 
                                               
                          
                       
        
                          ),
        ),
            ]),
        
      );
      
    
  }
}