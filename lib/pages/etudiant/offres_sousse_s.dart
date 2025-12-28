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
import 'package:stagepfe/pages/moreinfo.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/services/service_offreur.dart';
import 'package:stagepfe/utils/global.dart';

import '../../services/service_student.dart';
import '../offre2.dart';
ServOffreur _ServiceOffreur = ServOffreur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;


class ofsousse extends KFDrawerContent {
   User user = _firebaseAuth.currentUser!;

  @override
  State<ofsousse> createState() => _ofsousseState();
}

class _ofsousseState extends State<ofsousse> {
  int curent = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
          
            Padding(
              padding: const EdgeInsets.all(60),
              child: Text('Offers sousse'),
            ),
          ],
        ),
       
      ),
        backgroundColor:   Color(0xFFFFF5E0),
   body: Container(
     height: 300,                 
     
     child: FutureBuilder<QuerySnapshot>(
    future: _ServiceOffreur.fetchoffresoussesp("Sousse"),
      builder: (context, snapshot) {
        if(snapshot.hasData){
          return  ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder:(context, index) {
             
            return
             Padding(
                              padding:
                                  EdgeInsets.only(left: 20, right: 20, top: 30),
                              child: Container(
                                  height: 80,
                                  decoration: BoxDecoration(
                                  color: Color(0xFFFFDBC3),
                                  borderRadius: BorderRadius.circular(20)
                                  ),
                                  child: ListTile(
                                    title: Text(
                                      snapshot.data!.docs[index]['name'],
                                     style:TextStyle(fontSize: 20)
                                    ),
                                    subtitle: Text(
                                      snapshot.data!.docs[index]['date'],
                                      
                                    ),
                                    trailing: IconButton(
                                     
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => offre1(
                   
                    nameOffer: snapshot.data!.docs[index]["name"],
                    nameStudent: global.nameStudent,
                    phone:global.phone,
                    email:global.email,
                    starttime: snapshot.data!.docs[index]["starttime"],
                    endtime: snapshot.data!.docs[index]["endtime"],
                    descOffer: snapshot.data!.docs[index]["describe"],
                    uidOffer:snapshot.data!.docs[index]["uid"],
                    uidStudent:"${widget.user.uid}",
                    salaryOffer: snapshot.data!.docs[index]["salary"],
                  //  hourdebOffer: snapshot.data!.docs[index]["hourdeb"],
                   // hourfinOffer: snapshot.data!.docs[index]["hourfin"],
                    cityOffer: snapshot.data!.docs[index]["city"],
                    date: snapshot.data!.docs[index]["date"],
                     imageURL: snapshot.data!.docs[index]["imageURL"],
                  
                  ),
               
                  ),
                  
                  );
            }, icon: Icon(Icons.navigate_next, color: Colors.black), ),
                                     
                                         
                                     
                            ),
                            
            ));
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