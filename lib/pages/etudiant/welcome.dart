import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/choix.dart';
import 'package:stagepfe/pages/etudiant/navigation3.dart';
import 'package:stagepfe/utils/global.dart';
import '../../models/student.dart';
import '../../services/service_student.dart';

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
class welcome extends StatefulWidget {
  const welcome({super.key});

  @override
  State<welcome> createState() => _welcomeState();
}

class _welcomeState extends State<welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFFFFDBC3),
      body: Column(
        children: [
          Container(
            height: 700,
            width:500,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/etudiant3.png"))
            ),
          ),
          Padding(padding: const EdgeInsets.only(
            //  top: 50,
              left:15
            ),
            child: CupertinoButton(
              color:  Color(0xFFEE9E8E),
                        child: Text('Welcome',style: GoogleFonts.ubuntu(
                          color: Colors.white,
                          fontSize: 16
                        ),),
                        onPressed:(){
                           Navigator.pushReplacement(context, 
   MaterialPageRoute(builder: (context) =>navigation3()) );
    

                        }
            )),
        ],
      ),
      
    );
  }
}