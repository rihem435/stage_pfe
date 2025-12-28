import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/utils/global.dart';
import '../../models/demande.dart';
import '../../services/service_student.dart';
import 'Home_student.dart';
FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
ServStudent _servStudent = ServStudent();


class offre1 extends StatefulWidget {
  final String uidOffer;
  final String cityOffer;
  final String uidStudent;
  final String nameStudent;
  final String starttime;
   final String phone;
  final String email;
 // final String nameOffreure;
  final String salaryOffer;
  final String nameOffer;
  final String descOffer;
  final String endtime;
   final String date;
 // final String dateOffer;
   var imageURL;
  offre1({
    required this.uidOffer,
    required this.uidStudent,
    required this.cityOffer,
    required this.nameStudent,
    required this.salaryOffer,
    required this.starttime,
    required this.endtime,
   // required this.nameOffreure,
    required this.nameOffer,
    required this.descOffer,
   // required this.dateOffer,
    required this.imageURL,
     required this.phone,
    required this.email,
    required this.date,
  });

  @override
  State<offre1> createState() => _offre1State();
}

class _offre1State extends State<offre1> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detailed Offer",style: GoogleFonts.ubuntu(color: Colors.white,
        fontSize: 20)),
        centerTitle: true,
        backgroundColor:    Color(0xFFEE9E8E),
       
      ),
       backgroundColor:  Color(0xFFFFF5E0),
      body: Column(
        children: [
          SizedBox(height: 17,),
           SizedBox(
                               height: 115,
                               width: 115,
                             
                               child: Stack(
                                 
                                 fit: StackFit.expand,
                                 clipBehavior: Clip.none,
                                 children: [
                                   CircleAvatar(
                                      backgroundColor:  Color(0xFFEE9E8E),
                                       backgroundImage: CachedNetworkImageProvider("${widget.imageURL}"),
                                        // child: Image.network
                                          //    ("${widget.imageURL}",
                                             
        
                                  // ),
                                   )])),
      //  SizedBox(height: 100,),
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 30,
                left: 20,right: 20),
                child: Container(
                  height: 480,
                   width: 390,
                    decoration:BoxDecoration(
                   color: Color(0xFFEE9E8E), 
                     borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(39),
                          topRight: Radius.circular(39),
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(39)
                          ),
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
                    // borderRadius: BorderRadius.circular(23)
                ),
              
                
                 ),
              ),
               Column(
                 children: [
                   Padding(padding: const EdgeInsets.only(left: 60,
                            top: 60),
                              child: Center(
                                child: Text("${widget.nameOffer}",style: GoogleFonts.ubuntu(
                                  color: Color(0xFF190933),
                                  fontSize: 20,
                              
                                ),),
                              ),),
                              SizedBox(height: 10,),
                              Padding(
                                padding: const EdgeInsets.only(left: 50,),
                                child: Text("${widget.descOffer}"),
                              )
                 ],
               ),
                        
                          
                                                        // SizedBox(height: 140,),
                                                      Row(
                            
                                                      children: [
                                                         SizedBox(height: 340,),
                                                        SizedBox(width: 90,),
                                                        Icon(Icons.hourglass_top,  color:Color(0xFF190933),size: 50,),
                                                          Text("${widget.starttime}",
                                                           style: GoogleFonts.ubuntu(
                                                          color:  Color(0xFFFFF5E0),
                                                          fontSize: 20,
                                                          fontWeight: FontWeight.w700
                                                         ),),
                                                     SizedBox(width: 30,),
                                                      Icon(Icons.hourglass_bottom,  color:Color(0xFF190933),size: 50),
                                                          Text("${widget.endtime}",
                                                           style: GoogleFonts.ubuntu(
                                                          color: Color(0xFFFFF5E0),
                                                          fontSize: 20,
                                                          fontWeight: FontWeight.w700
                                                         ),
                                                          
                                                        ),
                                                      ],
                                                     ),
                         //  SizedBox(height: 50,)
                          Row(
                            children: [
                               SizedBox(height: 450,),
                             SizedBox(width: 120,),
                             Icon(Icons.attach_money,
                                color:Color(0xFF190933),
                               size: 30,

                              ),
                              
                               SizedBox(width: 20,),
                              Text("${widget.salaryOffer}",style:  GoogleFonts.ubuntu(
                                color:Color(0xFF190933),
                                fontSize: 20,

                              ),)
                            ],
                          ),
                         Row(
                            children: [
                               SizedBox(height:600,),
                             SizedBox(width: 120,),
                               Icon(Icons.calendar_month,
                                color:Color(0xFF190933),
                                size: 30,
                                
                              ),
                              
                               SizedBox(width: 20,),
                              Text("${widget.date}",style:  GoogleFonts.ubuntu(
                                color:Color(0xFF190933),
                                fontSize: 20,

                              ),)
                            ],
                          ),
                            Padding(
                               padding: const EdgeInsets.only(
                                  top:390,
                                  left: 100),
                                   child: Container(
                                     height: 55,
                                     width: 200,
                                       decoration: BoxDecoration(
                                            color:   Color(0xFFFFDBC3),
                                           borderRadius:BorderRadius.circular(20),
                                         ),
                                          
                                        child: CupertinoButton(
                        child: Text('Demand',style: GoogleFonts.ubuntu(
                          color: Color(0xFF190933),
                          fontSize: 20,
                         // fontWeight: FontWeight.normal
                        ),),
                                        onPressed: () { 
                                           const snacKBar = SnackBar(content: Text("Demand post with succes"),
                            backgroundColor:  Color(0xFF190933),
                            );
                            ScaffoldMessenger.of(context)
                            .showSnackBar(snacKBar);
                                          
                 
                  Navigator.pop(context);
                  Demande demande = Demande(
                    uidStudent: widget.uidStudent,
                    phone: widget.phone,
                    email: widget.email,
                    nameStudent: widget.nameStudent,
                    uidOffre: widget.uidOffer,
                    uid: _firebaseAuth.currentUser!.uid,
                    nameOffre: widget.nameOffer,
                   // nameOffreur:widget.nameOffreure,
                     city:widget.cityOffer,
                    // timestamp:_currentTime 
                  );
                  _servStudent.createDemande(
                      _firebaseAuth.currentUser!.uid, demande);
                                         },
                                             )
                                             ),
                                           )
             
                      
            ],
              
          ),
        ],
      ));

   
      

    
     
    
  }
}