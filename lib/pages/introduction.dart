import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:stagepfe/pages/choix.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';

class my extends StatefulWidget {
  const my({super.key});

  @override
  State<my> createState() => _myState();
}

class _myState extends State<my> {
    bool onlastpage=false;
   final controllerpage=PageController(
    initialPage: 0,
    
   );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controllerpage,
            onPageChanged: (index) {
              setState(() {
                onlastpage=(index==3);
              });
            },
            children: [
            intro(Text2:"Free Time Student", color:Colors.white,img: 'assets/student5.png', colortext1: Color(0xFF190933), colorcontainer: Color(0xFFEE9E8E), Text1: 'Students who are available to       \n   find a job to save money', ),
           introd(Text2:"Search Jobs", color: Colors.white, img: 'assets/job2.png', colortext1: Color(0xFFFFDBC3), colorcontainer:  Color(0xFF190933), Text1: "Student's Job helps you find jobs that fit your schedule",),
        intro(Text2:"  Eomployer Looking     \n     For a Worker", color:Colors.white, img: 'assets/soc11.png', colortext1: Color(0xFFFFF5E0),colorcontainer: Color(0xFFFFDBC3), Text1: 'This application helps small \n  business owners to find \nsomeone to collaborate with ',),
            introd(Text2:"Welcome On Board! ", color:Colors.white, img: 'assets/soc2.png',colortext1: Color(0xFFEE9E8E),colorcontainer: Color(0xFFFFF5E0), Text1: 'Communicate easily with the    \n                     owner', )
            ],
          
          ),

          Container(
            alignment: Alignment(0,0.9),
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                GestureDetector(
                  onTap: () {
                    controllerpage.jumpToPage(3);
                  },
                  child: Text("Skip",style: GoogleFonts.roboto(
                    color:  Color(0xFFEE9E8E),
                    fontSize:30,
                    fontWeight: FontWeight.w400, ),)),
                SmoothPageIndicator(
                  controller: controllerpage,
                  count: 4,
                  effect: SwapEffect(
                    activeDotColor:  Color(0xFFEE9E8E),
                    dotHeight: 16,
                    dotWidth: 16,
                    type: SwapType.yRotation,
                    dotColor:  Color(0xFF9E9E9E),
               
                  ),
                  
                ), 
                onlastpage 
                ?
                GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder:(context) =>choix()));
                  
                },
                child: Text("Done",style: GoogleFonts.roboto(
                    color:  Color(0xFFEE9E8E),
                    fontSize:30,
                    fontWeight: FontWeight.w400, ),)
                )
                : 
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () {
                      controllerpage.nextPage(duration:Duration(milliseconds: 500), curve: Curves.easeIn );          },
                    child: Text("Next",style: GoogleFonts.roboto(
                    color:  Color(0xFFEE9E8E),
                    fontSize:30,
                    fontWeight: FontWeight.w400, ),),
                  
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
class intro extends StatelessWidget {
  const intro({super.key, required this.img, required this.color, required this.Text2, required this.colortext1, required this.colorcontainer, required this.Text1, });
  final String img;
  final Color color;
  final String Text2;
   final String Text1;
  final Color colortext1;
  final Color colorcontainer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: color,
      body: Stack(
     
      children: [
     
          Positioned(
          right: 50,
          left: 50,
          child: Container(
            height: 500,
            width: 300,
            decoration: BoxDecoration(
              boxShadow: [
                        BoxShadow(
                          color: Color(0xFFEE9E8E),
                          offset: Offset(20, 20),
                          blurRadius: 50,
                        ),
                       
                      ],
               borderRadius: BorderRadius.only(
                //topLeft: Radius.circular(26),
                bottomLeft: Radius.circular(150),
                bottomRight: Radius.circular(150)
                ),
              color: colorcontainer,
            ),
          ) ,
          ),
           Center(
          child: Column(
            children: [ 
              Padding(
              padding: const EdgeInsets.only(left: 50,right: 50,
             top: 20 ),
              child: Text(Text2, style: GoogleFonts.pacifico(
                color: colortext1,
                fontSize: 30,
                fontWeight: FontWeight.w200),),
            ),
            Padding( padding: const EdgeInsets.only(left: 70,right: 50,
           top: 40  ),
              child: Column(
                children: [
                  Text(Text1, style: GoogleFonts.ubuntu(
                   // color: colortext1,
                    fontSize: 20,
                    fontWeight: FontWeight.w100),),
                    SizedBox(height: 20,),
                    Center(
                      child: Container( width: 70,
                                    height: 5,
                                    decoration: BoxDecoration(
                                       borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(5),
                                    bottomLeft: Radius.circular(5),
                                    topRight: Radius.circular(5),
                                    bottomRight: Radius.circular(5)
                                    ),color: Color(0xFF190933),
                                    ),
                                    
                                    
                                  ),
                    ),
                    
                ],
               
              ),
              
                
                ),
              SizedBox(height: 50,),
              Image.asset(img, width: 350, height: 350,),
             
            ],
          ),
        ),  
      ],

    )
    );
  }
}
class introd extends StatelessWidget {
  const introd ({super.key, required this.img, required this.color, required this.Text2, required this.colortext1, required this.colorcontainer, required this.Text1, });
  final String img;
  final Color color;
  final String Text2;
  final String Text1;
  final Color colortext1;
  final Color colorcontainer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: color,
      body: Stack(
     
      children: [
     
          Positioned(
            top: 350,
          right: 50,
          left: 50,
          child: Container(
            height: 500,
            width: 300,
            decoration: BoxDecoration(
               boxShadow: [
                        BoxShadow(
                          color: Color(0xFF190933),
                          offset: Offset(20, 20),
                          blurRadius: 50,
                        ),
                       
                      ],
               borderRadius: BorderRadius.only(
                topLeft: Radius.circular(150),
                topRight: Radius.circular(150)
                //bottomLeft: Radius.circular(150),
               // bottomRight: Radius.circular(150)
                ),
              color: colorcontainer,
            ),
          ) ,
          ),
           Center(
          child: Column(
            children: [ 
              Padding(
              padding: const EdgeInsets.only(left: 50,right: 50,
              top: 50),
              child: Text(Text2, style: GoogleFonts.pacifico(
                color: colortext1,
                fontSize: 30,
                fontWeight: FontWeight.w200),
                ),
              
            ),
            Padding( padding: const EdgeInsets.only(left: 70,right: 50,
            top: 40 ),
              child: Column(
                children: [
                  Text(Text1, style: GoogleFonts.ubuntu(
                   // color: colortext1,
                    fontSize: 20,
                    fontWeight: FontWeight.w100),
                    ),
                     SizedBox(height: 20,),
                    Center(
                      child: Container( width: 70,
                                    height: 5,
                                    decoration: BoxDecoration(
                                       borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(5),
                                    bottomLeft: Radius.circular(5),
                                    topRight: Radius.circular(5),
                                    bottomRight: Radius.circular(5)
                                    ),color: Color(0xFFEE9E8E),
                                    ),
                                    
                                    
                                  ),
                    ),
                ],
              ),),
              SizedBox(height: 120,),

              Image.asset(img, width: 350, height: 350,),
              
            ],
          ),
        ),  
      ],

    )
    );
  }
}
