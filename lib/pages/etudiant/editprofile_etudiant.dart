import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/services/service_student.dart';
import 'package:stagepfe/utils/global.dart';

ServStudent _authServiceStudent = ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

TextEditingController adressctr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController emailrctr = TextEditingController();
TextEditingController phonectr = TextEditingController();
final registerkeycl = GlobalKey<FormState>();

class edit extends KFDrawerContent {
  User user = _firebaseAuth.currentUser!;

  @override
  State<edit> createState() => _editState();
}

class _editState extends State<edit> {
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
    await FirebaseFirestore.instance.collection('student').add({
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
          backgroundColor: Color(0xFFEE9E8E),
          shadowColor: Color(0xFFFFDBC3),
          title: Row(
            children: [
              IconButton(
                  onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
              Padding(
                padding: const EdgeInsets.all(90),
                child: Text('Edit profil'),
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
        backgroundColor: Color(0xFFFFDBC3),
        body: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("student")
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
                          height: 30,
                        ),
                        SizedBox(
                          height: 115,
                          width: 115,
                          child: Stack(
                            fit: StackFit.expand,
                            clipBehavior: Clip.none,
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage("assets/ouma.png"),
                                backgroundColor: Color(0xFFEE9E8E),
                              ),
                              Positioned(
                                right: -16,
                                bottom: 0,
                                child: CupertinoButton(
                                  onPressed: () {
                                    global.empoffer = snapshot.data!['uid'];
                                    showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Text("Choose option"),
                                            content: SingleChildScrollView(
                                              child: ListBody(
                                                children: [
                                                  InkWell(
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.camera),
                                                        Text("Camera")
                                                      ],
                                                    ),
                                                  ),
                                                  InkWell(
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.image),
                                                        Text("Gallery")
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        });
                                  },
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Colors.grey,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Form(
                            key: registerkeycl,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 40),
                                  child: Container(
                                      height: 65,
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
                                          color: Color(0xFFEE9E8E),
                                          fontSize: 20,
                                          //fontWeight: FontWeight.w100
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Username",
                                          labelStyle: GoogleFonts.ubuntu(
                                              color: Color(0xFFEE9E8E),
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
                                                color: Color(0xFF190933),
                                                shadows: [
                                                  BoxShadow(
                                                    color: Colors.pink,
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
                                                  color: Color(0xFF190933),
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
                                      horizontal: 40),
                                  child: Container(
                                      height: 65,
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
                                          color: Color(0xFFEE9E8E),
                                          fontSize: 20,
                                          //fontWeight: FontWeight.w100
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Email",
                                          labelStyle: GoogleFonts.ubuntu(
                                              color: Color(0xFFEE9E8E),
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
                                                color: Color(0xFF190933),
                                                shadows: [
                                                  BoxShadow(
                                                    color: Colors.pink,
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
                                                  color: Color(0xFF190933),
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
                                      horizontal: 40),
                                  child: Container(
                                      height: 65,
                                      child: TextFormField(
                                        controller: phonectr,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "phonne cannot  Be empty";
                                          }
                                          if (!RegExp(
                                                  r'^(?:-?(?:0|[1-9][0-9]*))$')
                                              .hasMatch(value)) {
                                            return "please enter  your phone";
                                          }
                                          return null;
                                        },
                                        style: GoogleFonts.pacifico(
                                          color: Color(0xFFEE9E8E),
                                          fontSize: 20,
                                          //fontWeight: FontWeight.w100
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Phone",
                                          labelStyle: GoogleFonts.ubuntu(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 30,
                                              fontWeight: FontWeight.w400),
                                          hintText: "enter your num phone",
                                          hintStyle: GoogleFonts.ubuntu(
                                              color: Color(0xFFFFDBC3)),
                                          prefixIcon: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 1),
                                            child: SizedBox(
                                              width: 70,
                                              child: Icon(
                                                Icons.phone,
                                                color: Color(0xFF190933),
                                                shadows: [
                                                  BoxShadow(
                                                    color: Colors.pink,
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
                                                  color: Color(0xFF190933),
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
                                  height: 20,
                                ),
                                Row(children: [
                                  SizedBox(
                                    width: 200,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: Container(
                                        height: 54,
                                        width: 120,
                                        decoration: BoxDecoration(
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0xFFEE9E8E),
                                                offset: Offset(20, 20),
                                                blurRadius: 50,
                                              ),
                                              BoxShadow(
                                                  color: Color(0xFFFFDBC3),
                                                  offset: Offset(-20, -20),
                                                  blurRadius: 50),
                                            ],
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            gradient: LinearGradient(colors: [
                                              Color(0xFFEE9E8E),
                                              Color(0xFF190933),
                                              //Color(0xFFFFDBC3),
                                              // Color(0xFFFFF5E0),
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
                                          horizontal: 20),
                                      child: Container(
                                        height: 54,
                                        width: 120,
                                        decoration: BoxDecoration(
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0xFFEE9E8E),
                                                offset: Offset(20, 20),
                                                blurRadius: 50,
                                              ),
                                              BoxShadow(
                                                  color: Color(0xFFFFDBC3),
                                                  offset: Offset(-20, -20),
                                                  blurRadius: 50),
                                            ],
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            gradient: LinearGradient(colors: [
                                              Color(0xFFEE9E8E),
                                              Color(0xFF190933),
                                              //Color(0xFFFFDBC3),
                                              // Color(0xFFFFF5E0),
                                            ])),
                                        child: CupertinoButton(
                                            child: Text(
                                              'Cancel',
                                              style: GoogleFonts.ubuntu(
                                                  color: Colors.white,
                                                  fontSize: 20),
                                            ),
                                            onPressed: () async {
                                              Navigator.pop(context);
                                            }),
                                      ),
                                    ),
                                  ),
                                ])
                              ],
                            )),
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
