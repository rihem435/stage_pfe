import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/register_etudiant.dart';
import 'package:stagepfe/pages/employeur/registeroffreur.dart';

class choix extends StatefulWidget {
  const choix({super.key});

  @override
  State<choix> createState() => _choixState();
}

class _choixState extends State<choix> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors:[
                 Color(0xFF190933),
                Color(0xFFEE9E8E),
              ] ,
               begin: Alignment.topRight,
              end: Alignment.bottomLeft,),
            )),
           Padding(
             padding: const EdgeInsets.only(top: 120,
             left: 40,
             ),
             
               child: Text('this step is important so that each      team chooses its own workspace',style: GoogleFonts.ubuntu(
                color:Color.fromARGB(255, 252, 250, 250),
                fontWeight: FontWeight.w100,
                fontSize: 20,
               ),
             ),
           ),
           Padding(
             padding: const EdgeInsets.only(top: 70,
             left: 60,
             ),
             
               child: Text('Choose your Space',style: GoogleFonts.ubuntu(
                color:Color(0xFFEE9E8E),
                fontWeight: FontWeight.w500,
                fontSize: 30,
               ),
             ),
           ),
             
          InkWell(
            onTap: () {
               Navigator.push(context, MaterialPageRoute(builder:(context) =>loginof()));
            },
            child: Padding(padding: const EdgeInsets.only(
            left: 90,
            top: 510),
            child: Container(
              width: 500,
              height: 190,
              decoration: BoxDecoration(
                 borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(130),
                  bottomLeft: Radius.circular(130)
                  ),
                color: Color(0xFFFFDBC3),
                ),
            ),),
          ),
            Padding(
             padding: const EdgeInsets.only(top: 490,
             left: 90,
             ),
             child: Row(
              children: [
                 Column(children: [
                  Image.asset("assets/man.png",
                  height: 200,
                  width: 200,)
                ],),
             
                  Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Column(
                      children: [
                        Text("Employer", style: GoogleFonts.ubuntu(
                color:Color(0xFFEE9E8E),
                fontWeight: FontWeight.w500,
                fontSize: 24,),),
             
                      ],
                    ),
                  ),
              ],
             ),
           ),
           // Positioned(
           //   top: 100,
            //  left: 50,
             // child: Container(
              //  decoration:BoxDecoration(
                //  image: DecorationImage(
                 //   image:AssetImage("assets/enn.png"),
                  
               // ) ),
           // )),
            InkWell(
              onTap: () {
               Navigator.push(context, MaterialPageRoute(builder:(context) =>login3()));
            },
              child: Padding(padding: const EdgeInsets.only(
          right: 90,
          top: 220),
          child: Container(
              width: 500,
              height: 190,
              decoration: BoxDecoration(
                 borderRadius: BorderRadius.only(
                  topRight: Radius.circular(150),
                  bottomRight: Radius.circular(150)
                  ),
                color: Color(0xFFFFDBC3),
                ),
               
          ),),
            ),
           Padding(
             padding: const EdgeInsets.only(top: 230,
             left: 10,
             ),
             child: Row(
              children: [
                 Padding(
                   padding: const EdgeInsets.only(top: 70),
                   child: Column(children: [
                     Text("Student", style: GoogleFonts.ubuntu(
                color:Color(0xFFEE9E8E),
                fontWeight: FontWeight.w500,
                fontSize: 30,),)
                ],),
                 ),
               SizedBox(height: 20,),
                  Column(
                    children: [
                      Image.asset("assets/et.png",
                      height: 180,
                      width: 180,),
                    ],
                  )
              ],
             ),
           ),

     ] ),
        );
  }
}