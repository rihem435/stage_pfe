import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/ff.dart';
import 'package:stagepfe/services/service_student.dart';
import 'package:stagepfe/utils/global.dart';

import '../services/service_offreur.dart';
import 'etudiant/profile.dart';

ServOffreur _servOffreur = ServOffreur();

final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

TextEditingController adressctr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController emailrctr = TextEditingController();
TextEditingController phonectr = TextEditingController();
final registerkeycl = GlobalKey<FormState>();

class imageprofil extends StatefulWidget {
  User user = _firebaseAuth.currentUser!;

  @override
  State<imageprofil> createState() => _imageprofilState();
}

class _imageprofilState extends State<imageprofil> {
  bool isemailcorrect = false;
  bool isnamecorrect = false;
  bool isphonecorrect = false;
  bool isadressecorrect = false;
  late String imageURL;
  late File image;
  bool loading = false;
  final picker = ImagePicker();
  sendData() async {
    var storageImage = FirebaseStorage.instance.ref().child(image.path);
    var task = storageImage.putFile(image);
    imageURL = await (await task).ref.getDownloadURL();
    await FirebaseFirestore.instance.collection('offre').add({
      'name': '',
      'imageURL': imageURL,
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
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color(0xFF83A59B),
          shadowColor: Colors.white,
          title: Row(
            children: [
              IconButton(
                icon: Icon(Icons.menu),
                onPressed: () {},
              ),
              Padding(
                padding: const EdgeInsets.all(90),
                child: Text('Edit profile'),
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
        backgroundColor: Colors.white,
        body: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("offreur")
                .doc(widget.user.uid)
                .snapshots(),
            builder: (context, AsyncSnapshot snapshot) {
              if (snapshot.hasData) {
                namectr.text = snapshot.data!['name'];
                emailrctr.text = snapshot.data!['email'];
                adressctr.text = snapshot.data!['address'];
                phonectr.text = snapshot.data!['phone'];

                return Container(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Center(
                        child: Column(
                      children: [
                        SizedBox(
                          height: 40,
                        ),
                        SizedBox(
                          height: 115,
                          width: 115,
                          child: Stack(
                              fit: StackFit.expand,
                              clipBehavior: Clip.none,
                              children: [
                                CircleAvatar(
                                  backgroundImage: AssetImage("assets/4.png"),
                                  backgroundColor: Colors.white,
                                ),
                                Positioned(
                                  bottom: 10.0,
                                  right: 10,
                                  child: CupertinoButton(
                                    onPressed: () {
                                      global.empoffer = snapshot.data!['uid'];
                                      showDialog(
                                          context: context,
                                          builder: (builder) => tap());
                                    },
                                    child: Icon(
                                      Icons.camera_alt,
                                      color: Colors.grey,
                                      size: 30,
                                    ),
                                  ),
                                ),
                              ]),
                        ),
                        SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Form(
                              key: registerkeycl,
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 40,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Container(
                                        height: 70,
                                        width: 270,
                                        child: TextFormField(
                                          controller: namectr,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return "Name cannot  Be empty";
                                            }
                                            if (!RegExp(r'[A-Z]')
                                                .hasMatch(value)) {
                                              return "please enter  your Name";
                                            }
                                            return null;
                                          },
                                          style: GoogleFonts.pacifico(
                                            color: Color.fromARGB(
                                                255, 156, 154, 154),
                                            fontSize: 20,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Username",
                                            labelStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFF83A59B),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "enter your name",
                                            hintStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 1),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.person,
                                                  color: Color(0xFF83A59B),
                                                  shadows: [
                                                    BoxShadow(
                                                      color: Color(0xFF83A59B),
                                                      blurRadius: 20,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF83A59B),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                  color: isnamecorrect == false
                                                      ? Colors.red
                                                      : Colors.green,
                                                )),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 173, 11, 133),
                                                    width: 3)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 221, 21, 7),
                                                    width: 3)),
                                          ),
                                        )),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Container(
                                        height: 70,
                                        child: TextFormField(
                                          controller: emailrctr,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return "Mail cannot empty";
                                            }
                                            if (!RegExp(
                                                    r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$")
                                                .hasMatch(value)) {
                                              return "please enter valid mail";
                                            }
                                            return null;
                                          },
                                          style: GoogleFonts.pacifico(
                                            color: Color.fromARGB(
                                                255, 156, 154, 154),
                                            fontSize: 20,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Email",
                                            labelStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFF83A59B),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "User@gmail.com",
                                            hintStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 1),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.email,
                                                  color: Color(0xFF83A59B),
                                                  shadows: [
                                                    BoxShadow(
                                                      color: Color(0xFF83A59B),
                                                      blurRadius: 20,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            suffixIcon: isemailcorrect == false
                                                ? Icon(Icons.tab,
                                                    color: Colors.transparent)
                                                : Icon(Icons.done,
                                                    color: Colors.transparent),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF83A59B),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                  color: isemailcorrect == false
                                                      ? Colors.red
                                                      : Colors.green,
                                                )),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 173, 11, 133),
                                                    width: 3)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 221, 21, 7),
                                                    width: 3)),
                                          ),
                                        )),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Container(
                                        height: 70,
                                        child: TextFormField(
                                          controller: adressctr,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return "Address cannot  Be empty";
                                            }
                                            if (!RegExp(r'[A-Z]')
                                                .hasMatch(value)) {
                                              return "please enter  your Address";
                                            }
                                            return null;
                                          },
                                          style: GoogleFonts.pacifico(
                                            color: Color.fromARGB(
                                                255, 156, 154, 154),
                                            fontSize: 20,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Address",
                                            labelStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFF83A59B),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "enter your address",
                                            hintStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 1),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.location_history,
                                                  color: Color(0xFF83A59B),
                                                  shadows: [
                                                    BoxShadow(
                                                      color: Color(0xFF83A59B),
                                                      blurRadius: 20,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF83A59B),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                  color:
                                                      isadressecorrect == false
                                                          ? Colors.red
                                                          : Colors.green,
                                                )),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 173, 11, 133),
                                                    width: 3)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 221, 21, 7),
                                                    width: 3)),
                                          ),
                                        )),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Container(
                                        height: 70,
                                        child: TextFormField(
                                          controller: phonectr,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return "phone cannot  Be empty";
                                            }
                                            if (!RegExp(
                                                    r'^(?:-?(?:0|[1-9][0-9]*))$')
                                                .hasMatch(value)) {
                                              return "please enter  your phone";
                                            }
                                            return null;
                                          },
                                          style: GoogleFonts.pacifico(
                                            color: Color.fromARGB(
                                                255, 156, 154, 154),
                                            fontSize: 20,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Phone",
                                            labelStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFF83A59B),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "enter your phone number",
                                            hintStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 1),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.phone,
                                                  color: Color(0xFF83A59B),
                                                  shadows: [
                                                    BoxShadow(
                                                      color: Color(0xFF83A59B),
                                                      blurRadius: 20,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF83A59B),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                  color: isphonecorrect == false
                                                      ? Colors.red
                                                      : Colors.green,
                                                )),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 173, 11, 133),
                                                    width: 3)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 221, 21, 7),
                                                    width: 3)),
                                          ),
                                        )),
                                  ),
                                  SizedBox(
                                    height: 40,
                                  ),
                                  Row(children: [
                                    SizedBox(
                                      width: 200,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 30),
                                        child: Container(
                                          height: 54,
                                          width: 120,
                                          decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Color(0xFF83A59B),
                                                  offset: Offset(20, 20),
                                                  blurRadius: 50,
                                                ),
                                                BoxShadow(
                                                    color: Color(0xFFbcbcbc),
                                                    offset: Offset(-20, -20),
                                                    blurRadius: 50),
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              gradient: LinearGradient(colors: [
                                                Color(0xFFbcbcbc),
                                                Color(0xFF83A59B),
                                              ])),
                                          child: CupertinoButton(
                                            child: Text(
                                              'Save',
                                              style: GoogleFonts.ubuntu(
                                                  color: Colors.white,
                                                  fontSize: 20),
                                            ),
                                            onPressed: () async {
                                              snapshot.data!.reference.update({
                                                "name": namectr.text,
                                                "email": emailrctr.text,
                                                "adress": adressctr.text,
                                                "phone": phonectr.text,
                                              }).whenComplete(
                                                  () => Navigator.pop(context));
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 200,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 30),
                                        child: Container(
                                          height: 54,
                                          width: 120,
                                          decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Color(0xFF83A59B),
                                                  offset: Offset(20, 20),
                                                  blurRadius: 50,
                                                ),
                                                BoxShadow(
                                                    color: Color(0xFFbcbcbc),
                                                    offset: Offset(-20, -20),
                                                    blurRadius: 50),
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              gradient: LinearGradient(colors: [
                                                Color(0xFFbcbcbc),
                                                Color(0xFF83A59B),
                                              ])),
                                          child: CupertinoButton(
                                              child: Text(
                                                'Cancel',
                                                style: GoogleFonts.ubuntu(
                                                    color: Colors.white,
                                                    fontSize: 20),
                                              ),
                                              onPressed: () async {
                                                Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            pr()));
                                              }),
                                        ),
                                      ),
                                    ),
                                  ])
                                ],
                              )),
                        ),
                      ],
                    )),
                  ),
                );
              } else {
                return Container(
                  color: Colors.white,
                );
              }
            }));
  }
}

Widget tap() {
  return Container(
    height: 100,
    width: 100,
    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    child: Column(
      children: [
        Text(
          "Choose profile photo",
          style: TextStyle(
            fontSize: 24,
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              child: Row(
                children: [
                  Icon(
                    Icons.camera,
                    size: 30,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Camera",
                    style: TextStyle(fontSize: 18),
                  )
                ],
              ),
            ),
            SizedBox(
              width: 70,
            ),
            InkWell(
              child: Row(
                children: [
                  Icon(
                    Icons.image,
                    size: 30,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Gallery",
                    style: TextStyle(fontSize: 18),
                  )
                ],
              ),
            )
          ],
        )
      ],
    ),
  );
}
