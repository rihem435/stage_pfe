import 'dart:io';
import 'package:stagepfe/pages/img.dart';
import 'package:stagepfe/utils/global.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';

import 'formulaire.dart';

FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

class image2 extends StatefulWidget {
  User user = _firebaseAuth.currentUser!;
  final String name;

  image2({
    required this.name,
  });
  @override
  State<image2> createState() => _image2State();
}

class _image2State extends State<image2> {
  final picker = ImagePicker();
  bool loading = false;
  TextEditingController result = TextEditingController();
  late File image;
  late String imageUrl;

  sendData() async {
    var storageImage = FirebaseStorage.instance.ref().child(image.path);
    var task = storageImage.putFile(image);
    imageUrl = await (await task).ref.getDownloadURL();
    await FirebaseFirestore.instance
        .collection('offre')
        .add({'name': "", 'imageUrl': imageUrl});
  }

  Future getIm() async {
    final result = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      image = result as File;
      sendData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('offreur')
            .doc(widget.user.uid)
            .snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            return Scaffold(
              appBar: AppBar(
                title: Text(''),
                centerTitle: true,
                backgroundColor: Color(0xFF013C42),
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
                child: Center(
                  child: Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 70, vertical: 70),
                          ),
                          SizedBox(
                            height: 300,
                          ),
                          RawMaterialButton(
                              elevation: 10,
                              fillColor: Color(0xFF013C42),
                              child: Text(
                                "add a post",
                                style: TextStyle(color: Colors.white),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 49, vertical: 10),
                              onPressed: () {
                                global.uidemployeur = snapshot.data!['uid'];
                                showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: Text(
                                          "Choose option",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF013C42),
                                          ),
                                        ),
                                        content: SingleChildScrollView(
                                          child: ListBody(children: [
                                            InkWell(
                                              onTap: () => showpostDialog2(
                                                  context, user),
                                              splashColor: Color(0xFF013C42),
                                              child: Row(children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Icon(
                                                    Icons.camera,
                                                    color: Color(0xFF013C42),
                                                  ),
                                                ),
                                                Text(
                                                  'Camera',
                                                  style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xFF013C42)),
                                                )
                                              ]),
                                            ),
                                            InkWell(
                                              onTap: () => showpostDialog1(
                                                  context, user),
                                              splashColor: Color(0xFF013C42),
                                              child: Row(children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Icon(
                                                    Icons.image,
                                                    color: Color(0xFF013C42),
                                                  ),
                                                ),
                                                Text(
                                                  'Gallery',
                                                  style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xFF013C42)),
                                                )
                                              ]),
                                            )
                                          ]),
                                        ),
                                      );
                                    });
                              })
                        ],
                      )),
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
        });
  }

  void showpostDialog1(BuildContext context, user) {
    postDialog(user).showpostDialog(context, ImageSource.gallery);
  }

  void showpostDialog2(BuildContext context, user) {
    postDialog(user).showpostDialog(context, ImageSource.camera);
  }
}
