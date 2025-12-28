import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';



import 'package:stagepfe/pages/introduction.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
     @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 10),() =>
    Navigator.pushReplacement(context, 
   MaterialPageRoute(builder: (context) =>my()) ));
      
   
    // TODO: implement initState
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                 
                  
                Color(0xFF190933),
                 Color(0xFFEE9E8E),
                 Color(0xFFFFDBC3),
                Color(0xFFFFF5E0),  
                    
                    
               
               
                
                ],
                begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),),
          Center(child:Column(
            children: [
              SizedBox(height: 150,),
              Image.asset("assets/logo.png",
              height: 450,
              width: 400,),
              
             Positioned(top: 10,
                child: Shimmer.fromColors(child: Text('....',style: GoogleFonts.pacifico(
                  fontSize: 100,
                  fontWeight: FontWeight.w700
                ),), baseColor: Colors.white, highlightColor: Color(0xFF190933),),
             )
            ],
          ) 
          
          ),
      
        ]      
           
    ),

         
        
      );
  
  }
}
