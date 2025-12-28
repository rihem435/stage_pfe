import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/pages/offre2.dart';
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;


class Kairouan extends KFDrawerContent {
   User user = _firebaseAuth.currentUser!;

  @override
  State<Kairouan> createState() => _kairouanState();
}

class _kairouanState extends State<Kairouan> {
  int curent = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
            IconButton(onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
            Padding(
              padding: const EdgeInsets.all(90),
              child: Text('Offers'),
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => login3()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
        backgroundColor:   Color(0xFFFFF5E0),
   body: Container(
                      
     
     child: StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
      .collection('offre')
      .where("city", isEqualTo: "Kairouan")
      .snapshots(),
      builder: (context, snapshot) {
        if(snapshot.hasData){
          return  ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder:(context, index) {
                 
            return Container(
              height: 800,
              child: CarouselSlider.builder(
                            itemCount: snapshot.data!.docs.length, 
                            itemBuilder: (context, index, realIndex) {
                              DocumentSnapshot documentSnapshot = snapshot.data!.docs[index];
                             
                              return  Padding(
                                padding:  const EdgeInsets.only(left: 1, right: 1),
                                child: InkWell(
                                   onTap: () {
                               Navigator.push(context, 
                                MaterialPageRoute(builder: (context)=>
                                offre2(
                                //  boxId: documentSnapshot['uid'],
                                //  boxName: documentSnapshot['nom'],
                                )));
                            },
                                  child: Container(
                                    
                                      height: 200,
                                      width: 500,
                                   
                                      child: Stack(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(),
                                            child: Column(
                                              children: [
                                                SizedBox(height: 30,),
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 32, right: 10),
                                                  child: Container(
                                                   
                                                    height: 160,
                                                    width: 400,
                                                    decoration: BoxDecoration(
                                                        border: const GradientBoxBorder(
                                                        gradient: LinearGradient(
                                                           begin: Alignment.topCenter,
                                                          colors: [
                                                          
                                                         Color(0xFF190933),
                                                         Color.fromARGB(255, 180, 116, 103),
                                                          
                                                          
                                                          ],
                                                            stops: [0.1 , 0.6]),
                                                        width: 2
                                                      ),
                                                       color:   Color(0xFFEE9E8E),
                                                       borderRadius: BorderRadius.circular(9),
                                                       boxShadow: [
                                                        BoxShadow(
                                                          color:    Color(0xFFFFDBC3),
                                                          blurRadius: 40,
                                                          offset: Offset(0, 9)
                                                        )
                                                       ]
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        SizedBox(height: 60,),
                                                        Padding(
                                                          padding: const EdgeInsets.only(left: 10),
                                                          child: Text(documentSnapshot['name'],
                                                          style: GoogleFonts.yesevaOne(
                                                            decoration: TextDecoration.underline,
                                                            fontSize: 19,
                                                            color: Color.fromARGB(255, 15, 235, 147)
                                                          ),),
                                                        ),
                                                        
                                                       
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            
                                          ),
                                            
                                         
                                        ]),
                                    
                                  ),
                                ),
                              );
              
                            }, 
                            options: CarouselOptions(
                                  
                                  autoPlay: false,
                                  enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                                  scrollDirection: Axis.vertical,
                                  
                                  enlargeFactor: 0.50,
                                  
                                  viewportFraction: 0.250,
                                  enlargeCenterPage: true,
                                  pageSnapping: true,
                                  onPageChanged: (index, reason) {
                                    setState(() {
                                      curent= index;
                                    });
                                  },
                                ),
                                ),
            );
              });
          
        }else{
          return Container(
            height: 800,
            color: Colors.white,
          );
        }
      }
      ),
                  
            
          ),
    );
  }
}