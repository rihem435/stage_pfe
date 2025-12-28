import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/utils/global.dart';

final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

TextEditingController adressctr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController emailrctr = TextEditingController();
TextEditingController phonectr = TextEditingController();
final registerkeycl = GlobalKey<FormState>();

class edit2 extends KFDrawerContent {
  User offreur = _firebaseAuth.currentUser!;

  @override
  State<edit2> createState() => _editState();
}

class _editState extends State<edit2> {
  String? selectValue1;
  final List<String> items = ['Kairouan', 'Sousse', 'Monastir', 'Nabeul'];
  bool isemailcorrect = false;
  bool isnamecorrect = false;
  bool isphonecorrect = false;
  bool isadressecorrect = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromARGB(255, 245, 243, 243),
        appBar: AppBar(
          title: Text("Edit Profil",
              style: GoogleFonts.ubuntu(color: Colors.white, fontSize: 25)),
          centerTitle: true,
          backgroundColor: Color(0xFFEE9E8E),
        ),
        body: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('student')
                .doc(widget.offreur.uid)
                .snapshots(),
            builder: (context, AsyncSnapshot snapshot) {
              if (snapshot.hasData) {
                emailrctr.text = snapshot.data!['email'];
                namectr.text = snapshot.data!['name'];
                phonectr.text = snapshot.data!['phone'];

                return Container(
                    child: SingleChildScrollView(
                        physics: BouncingScrollPhysics(),
                        child: Center(
                          child: Column(children: [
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
                                        backgroundColor: Color(0xFFEE9E8E),
                                        child: Icon(
                                          Icons.person,
                                          size: 100,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ])),
                            Form(
                                key: registerkeycl,
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 25,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30),
                                      child: TextFormField(
                                        style: GoogleFonts.cabin(
                                          fontSize: 20,
                                          color: Color(0xFFEE9E8E),
                                        ),
                                        controller: namectr,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Username cannot be empty!!';
                                          }
                                          if (!RegExp(r'^[a-zA-Z\s]+$')
                                              .hasMatch(value)) {
                                            return 'Invalid username';
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                            labelText: "Username",
                                            labelStyle: GoogleFonts.montserrat(
                                                color: Color(0xFFEE9E8E),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "your username",
                                            hintStyle: GoogleFonts.montserrat(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Icon(
                                              Icons.person,
                                              color: Color(0xFF190933),
                                              shadows: [
                                                BoxShadow(
                                                  color: Colors.pink,
                                                  blurRadius: 20,
                                                )
                                              ],
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF190933),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: Color(0xFFFFDBC3),
                                                width: 2,
                                              ),
                                            ),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        209, 138, 138, 138),
                                                    width: 2)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Colors.red,
                                                    width: 2))),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30),
                                      child: TextFormField(
                                        style: GoogleFonts.cabin(
                                          fontSize: 20,
                                          color: Color(0xFFEE9E8E),
                                        ),
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        controller: emailrctr,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Mail cannot be empty!';
                                          }
                                          ;
                                          if (!RegExp(
                                                  r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$")
                                              .hasMatch(value)) {
                                            return 'Please enter a valid mail';
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                            labelText: "Email",
                                            labelStyle: GoogleFonts.montserrat(
                                                color: Color(0xFFEE9E8E),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "user@gmail.com",
                                            hintStyle: GoogleFonts.montserrat(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Icon(
                                              Icons.email,
                                              color: Color(0xFF190933),
                                              shadows: [
                                                BoxShadow(
                                                  color: Colors.pink,
                                                  blurRadius: 20,
                                                )
                                              ],
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF190933),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: Color(0xFFFFDBC3),
                                              ),
                                            ),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        209, 138, 138, 138),
                                                    width: 2)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Colors.red,
                                                    width: 2))),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30),
                                      child: TextFormField(
                                        style: GoogleFonts.cabin(
                                          fontSize: 20,
                                          color: Color(0xFFEE9E8E),
                                        ),
                                        controller: phonectr,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Phnne cannot  Be empty!';
                                          }
                                          if (!RegExp(
                                                  r'^(?:-?(?:0|[1-9][0-9]*))$')
                                              .hasMatch(value)) {
                                            return 'Please enter a valid phone';
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                            labelText: "Phone",
                                            labelStyle: GoogleFonts.montserrat(
                                                color: Color(0xFFEE9E8E),
                                                fontSize: 30,
                                                fontWeight: FontWeight.w400),
                                            hintText: "your phone",
                                            hintStyle: GoogleFonts.montserrat(
                                                color: Color(0xFFFFDBC3)),
                                            prefixIcon: Icon(Icons.phone,
                                                color: Color(0xFF190933),
                                                shadows: [
                                                  BoxShadow(
                                                    color: Colors.pink,
                                                    blurRadius: 20,
                                                  )
                                                ]),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Color(0xFF190933),
                                                    width: 3)),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: Color(0xFFFFDBC3),
                                                width: 2,
                                              ),
                                            ),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Color.fromARGB(
                                                        209, 138, 138, 138),
                                                    width: 2)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                borderSide: BorderSide(
                                                    color: Colors.red,
                                                    width: 2))),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30),
                                      child: Container(
                                        height: 60,
                                        child: DropdownButtonHideUnderline(
                                            child: DropdownButton2<String>(
                                          value: selectValue1,
                                          onChanged: (value) {
                                            setState(() {
                                              selectValue1 = value!;
                                              global.selectville1 = value;
                                            });
                                          },

                                          hint: Row(
                                            children: [
                                              Icon(
                                                Icons.location_city,
                                                color: Color(0xFF190933),
                                                shadows: [
                                                  BoxShadow(
                                                      color: Colors.pink,
                                                      blurRadius: 20),
                                                ],
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                "City",
                                                style: GoogleFonts.montserrat(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 22,
                                                ),
                                              ),
                                            ],
                                          ),

                                          items: items
                                              .map(
                                                (item) =>
                                                    DropdownMenuItem<String>(
                                                  value: item,
                                                  child: Row(
                                                    children: [
                                                      const SizedBox(
                                                        width: 50,
                                                        child: Icon(
                                                          Icons
                                                              .location_city_sharp,
                                                          size: 26,
                                                          color:
                                                              Color(0xFF190933),
                                                          shadows: [
                                                            BoxShadow(
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      231,
                                                                      94,
                                                                      140),
                                                              offset:
                                                                  Offset(3, 3),
                                                              spreadRadius: 1,
                                                              blurRadius: 20,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        item,
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF190933),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )
                                              .toList(),

                                          /// ✅ NEW API ( parameters )
                                          iconStyleData: const IconStyleData(
                                            icon: Icon(Icons.arrow_drop_down,
                                                size: 30),
                                            iconDisabledColor:
                                                Color(0xFFFFF5E0),
                                          ),

                                          buttonStyleData: ButtonStyleData(
                                            height: 50,
                                            width: 400,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              border: Border.all(
                                                color: Color(0xFF190933),
                                                width: 3,
                                              ),
                                              color: const Color(0xFFFFF5E0),
                                            ),
                                            elevation: 2,
                                          ),

                                          menuItemStyleData:
                                              const MenuItemStyleData(
                                            height: 40,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 14),
                                          ),

                                          dropdownStyleData: DropdownStyleData(
                                            maxHeight: 700,
                                            width: 200,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              color: const Color(0xFFFFF5E0),
                                            ),
                                            elevation: 8,
                                            offset: const Offset(0, -8),

                                            scrollbarTheme: ScrollbarThemeData(
                                              radius: const Radius.circular(40),
                                              thickness: MaterialStateProperty
                                                  .all<double>(6),
                                              thumbVisibility:
                                                  MaterialStateProperty.all<
                                                      bool>(true),
                                            ),
                                          ),
                                        )),
                                      ),
                                    ),
                                  ],
                                )),
                            SizedBox(
                              height: 25,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 70,
                                  width: 140,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                      Color(0xFFEE9E8E),
                                      Color(0xFF190933),
                                      //Color(0xFFFFDBC3),
                                      // Color(0xFFFFF5E0),
                                    ]),
                                    borderRadius: BorderRadius.circular(16),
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
                                  ),
                                  child: CupertinoButton(
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit,
                                            color: Color(0xFF190933)),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          "Save",
                                          style: GoogleFonts.cabin(
                                              fontSize: 20,
                                              color: Colors.white),
                                        ),
                                      ],
                                    ),
                                    onPressed: () async {
                                      if (registerkeycl.currentState!
                                          .validate()) {
                                        try {
                                          await _firebaseFirestore
                                              .collection('student')
                                              .doc(widget.offreur.uid)
                                              .update({
                                            'nom': namectr.text,
                                            'email': emailrctr.text,
                                            'phone': phonectr.text,
                                            'city': global.selectville1
                                          }).whenComplete(
                                                  () => Navigator.pop(context));

                                          showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                  title: Text(
                                                    'Success',
                                                  ),
                                                  content:
                                                      Text('Profile updated!'),
                                                  actions: [
                                                    TextButton(
                                                        onPressed: () {
                                                          Navigator.of(context)
                                                              .pop();
                                                        },
                                                        child: Text('OK'))
                                                  ],
                                                );
                                              });
                                        } catch (error) {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                title: Text('Error'),
                                                content: Text(
                                                    'Failed to update profile.'),
                                                actions: [
                                                  TextButton(
                                                    child: Text('OK'),
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop();
                                                    },
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        }
                                      }
                                    },
                                  ),
                                ),
                                SizedBox(width: 20),
                                Container(
                                  height: 70,
                                  width: 140,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                      Color(0xFFEE9E8E),
                                      Color(0xFF190933),
                                      //Color(0xFFFFDBC3),
                                      // Color(0xFFFFF5E0),
                                    ]),
                                    borderRadius: BorderRadius.circular(16),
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
                                  ),
                                  child: CupertinoButton(
                                    child: Row(
                                      children: [
                                        Icon(Icons.cancel_outlined,
                                            color: Color(0xFF190933)),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          "Cancel",
                                          style: GoogleFonts.cabin(
                                              fontSize: 20,
                                              color: Colors.white),
                                        ),
                                      ],
                                    ),
                                    onPressed: () async {
                                      Navigator.pop(context);
                                    },
                                  ),
                                )
                              ],
                            ),
                          ]),
                        )));
              } else {
                return Container(
                  color: Colors.white,
                );
              }
            }));
  }
}
