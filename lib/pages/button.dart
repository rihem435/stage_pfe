import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});
  
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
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
            button(Text2:"Free Time Student", color:Color(0xFFEE9E8E),img: 'assets/splash.png',colortext1:Color.fromARGB(96, 12, 168, 51), ),
            button(Text2:"Search Jobs", color: Color.fromARGB(255, 238, 172, 203), img: 'assets/job.png', colortext1:Colors.black38, ),
            button(Text2:"Eomployer Looking For a Worker", color:Color(0xFFFFDBC3), img: 'assets/soce.png', colortext1:Color.fromARGB(96, 230, 25, 25),),
             button(Text2:"Welcome On Board !", color:Color(0xFFfba2d5), img: 'assets/soc2.png', colortext1:Color.fromARGB(96, 89, 8, 121),)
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
                    color: Colors.black,
                    fontSize:30,
                    fontWeight: FontWeight.w400, ),)),
                SmoothPageIndicator(
                  controller: controllerpage,
                  count: 4,
                  effect: CustomizableEffect(
                    dotDecoration: DotDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(50)
                    ),
                      activeDotDecoration: DotDecoration(
                        color: Color(0xFFb263fc),
                        borderRadius: BorderRadius.circular(50),
                        height: 20,
                      ),
                  ) ,
                  

                  
                ),
                onlastpage 
                ?
                GestureDetector(
                onTap: () {
                  
                },
                child: Text("Done",style: GoogleFonts.roboto(
                  color:Colors.black,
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
                      color: Colors.black,
                      fontSize:30,
                      fontWeight: FontWeight.w400, ),),
                  
                  ),
                )
              ],
            ),
          )
        ]
          )
    );   
     
   
  }
}
class button extends StatelessWidget {
  const button({super.key, required this.img, required this.color, required this.Text2, required this.colortext1});
   final String img;
  final Color color;
  final String Text2;
  final Color colortext1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: color,
      body: Stack(
     
      children: [
        Center(
          child: Column(
            children: [
              
              SizedBox(height: 200,),
              Image.asset(img, width: 350, height: 350,),
               Padding(
              padding: const EdgeInsets.only(left: 50,right: 50,
              top: 5),
              child: Text(Text2, style: GoogleFonts.pacifico(
                color: colortext1,
                fontSize: 30,
                fontWeight: FontWeight.w200),),
            ),
              
            ],

          ),
        ),
        Padding(
                 padding: const EdgeInsets.only(left: 320,
                 top: 0),
                 child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                    image:AssetImage("assets/bottom1.png"),
                    fit: BoxFit.cover,
                  ),
                 )
            )),
      ]
               )
      
      
     
    );
  }
}