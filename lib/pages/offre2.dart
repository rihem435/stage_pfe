import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';


class offre2 extends StatefulWidget {
  const offre2({super.key});

  @override
  State<offre2> createState() => _offre2State();
}

class _offre2State extends State<offre2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: Text("Caffe",style: GoogleFonts.ubuntu(color: Color(0xFF190933),
        fontSize: 20),),
        centerTitle: true,
        backgroundColor:    Color(0xFFEE9E8E),
        actions: [
          IconButton(
            onPressed: () {
             
            },
          icon: Icon(Icons.menu),color: Color(0xFF190933),)
        ],
      ),
       backgroundColor:  Color(0xFFFFF5E0),
      body: Column(
        children: [
          Image.asset("assets/caffe.png"),
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                left: 20,right: 20),
                child: Container(
                  height: 500,
                   width: 390,
                    decoration:BoxDecoration(
                  gradient: LinearGradient(
                    colors: [ 
                      Color(0xFFEE9E8E),
                      // Color(0xFF190933),
                      Color(0xFFEE9E8E),
                     ],),
                     borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(39),
                          topRight: Radius.circular(39),
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(39)
                          ),
                    // borderRadius: BorderRadius.circular(23)
                ),
                
                
                 ),
              ),
               Padding(padding: const EdgeInsets.only(left: 25,
                        top: 100),
                          child: Text("Caffe",style: GoogleFonts.ubuntu(
                            color: Color(0xFF190933),
                            fontSize: 30,

                          ),),),
                         // SizedBox(height: 50,),
                          Padding(padding: const EdgeInsets.only(left: 25,
                        top: 200),
                          child: Text("Heures",style: GoogleFonts.ubuntu(
                            color: Color(0xFF190933),
                            fontSize: 30,

                          ),),),
                         //  SizedBox(height: 50,),
                          Padding(padding: const EdgeInsets.only(left: 25,
                        top: 250),
                          child: Text("salaires",style: GoogleFonts.ubuntu(
                            color:Color(0xFF190933),
                            fontSize: 30,

                          ),),),
                            Padding(
                               padding: const EdgeInsets.only(
                                  top:400,
                                  left: 300),
                                   child: Container(
                                     height: 50,
                                     width: 70,
                                       decoration: BoxDecoration(
                                            color:   Color.fromARGB(255, 212, 193, 189),
                                           borderRadius:BorderRadius.circular(25), ),
                                          
                                        child: TextButton( child: Text("see",),
                                        onPressed: () {  },
                                             )
                                             ),
                                           )
             
                      
            ],
              
          ),
        ],
      )
    );
  }
}