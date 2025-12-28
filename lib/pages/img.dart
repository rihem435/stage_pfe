import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stagepfe/models/offreur.dart';
import 'package:stagepfe/pages/ajoute.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/services/service_offreur.dart';
import 'package:stagepfe/utils/global.dart';


ServOffreur _servOffreur= ServOffreur();
 final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;

   
User user = _firebaseAuth.currentUser!;
class img extends StatefulWidget {
  img({super.key});
 User user = _firebaseAuth.currentUser!;

  @override
  State<img> createState() => _imgState();
}

class _imgState extends State<img> {
  late String imgURL;
  late File image;
  bool loading=false;
  final picker = ImagePicker();
  TextEditingController result = TextEditingController();

sendData() async {
  var storageImage = FirebaseStorage.instance
  .ref().child(image.path);
  var task = storageImage.putFile(image);
  imgURL= await(await task).ref.getDownloadURL();
  await FirebaseFirestore.instance
  .collection('offre')
  .add({'name':'',
  'imageURL':imgURL,
  });
}


   Future getImage() async {
    final result = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      image = result as File;
      sendData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
        .collection('offreur')
        .doc(widget.user.uid)
        .snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.hasData){
          return Scaffold(  appBar: AppBar(
        title: Text('hgfd'),
        centerTitle: true,
        backgroundColor: Color(0xFFEE9E8E),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => loginof()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),

         body: SafeArea(
        child:
        Center(
          child:
        Container(
            decoration: BoxDecoration(
         image: DecorationImage(
           
           image: AssetImage("assets/cam.png"),
          
           )),
           
          child:Column(children: [
          Padding(
     padding:  EdgeInsets.symmetric(horizontal: 70, vertical: 70),
     
        
      ),
        SizedBox(height: 270,),
          RawMaterialButton(
            elevation: 10,
            fillColor: Color(0xFFEE9E8E), 
            child: Text("add a post", style: TextStyle(color: Colors.white),),
            padding:  EdgeInsets.symmetric(horizontal: 49, vertical:10 ),
            
            onPressed: () {
              global.nomoffreur= snapshot.data!['uid'];
              showDialog(context: context, builder:(BuildContext context) {
                return AlertDialog(
                  title: Text("Choose option",
                  style: TextStyle(fontWeight: FontWeight.w600,
                  color: Color(0xFF190933),
                  ),),
                  content: SingleChildScrollView(
                  child:
                  ListBody(children: [

                    InkWell(
                      onTap: () => showOfferDialog1(context, user)
                      
                      ,
                      splashColor: Color.fromARGB(255, 213, 217, 218),
                    child: Row(children: [
                      Padding(padding: const EdgeInsets.all(8.0),
                      child:Icon(Icons.camera,
                      color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                      ),
                      ),
                      Text('Camera',style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color:   Color(0xFFEE9E8E),
                      ),)
                    ]),
                    ),
                    InkWell(
                      onTap: () => showOfferDialog2(context, user),
                      
                      
                      splashColor: Color.fromARGB(255, 213, 217, 218),
                    child: Row(children: [
                      Padding(padding: const EdgeInsets.all(8.0),
                      child:Icon(Icons.image,
                      color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                      ),
                      ),
                      Text('Gallery',style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color:  Color(0xFFEE9E8E),
                      ),)
                    ]),) 

                  ]),
                  ),
                );
              });
            })
         ],)

           ),
           
           
    
          
        
         ),
      
      ),
    );
     } else {
             return Center(
                    child: SizedBox(
                      height: 43,
                      width: 43,
                      
                    ),
                  );
        }
        }
    ));
  }
  void showOfferDialog1(BuildContext context,user){
    OfferForm(User).showOfferDialog(context, ImageSource.camera);
  }
  void showOfferDialog2(BuildContext context, user){
    OfferForm(User).showOfferDialog(context, ImageSource.gallery);
  }
}