import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stagepfe/models/student.dart';
import 'package:stagepfe/pages/etudiant/profile.dart';
import 'package:stagepfe/pages/etudiant/welcome.dart';
import 'package:stagepfe/pages/home.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';
import 'package:stagepfe/pages/etudiant/navigation3.dart';
import 'package:stagepfe/pages/str.dart';
import 'package:stagepfe/services/service_student.dart';
import 'package:stagepfe/utils/global.dart';

ServStudent _authServiceStudent = ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

TextEditingController ConfirmepasswordC = TextEditingController();
TextEditingController cityctr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController emailrctr = TextEditingController();
TextEditingController phonectr = TextEditingController();
TextEditingController passwordrctr = TextEditingController();
final registerkeycl = GlobalKey<FormState>();

class register2 extends StatefulWidget {
  const register2({super.key});

  @override
  State<register2> createState() => _register2State();
}

class _register2State extends State<register2> {
  String? selectValue1;
  final List<String> items = ['Kairouan', 'Sousse', 'Monastir', 'Nabeul'];
  bool isemailcorrect = false;
  bool isnamecorrect = false;
  bool isphonecorrect = false;
  bool ispasswordcorrect = false;
  bool isConfirm = true;

  bool isVisibler = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5E0),
      body: Stack(children: [
        Positioned(
          // height: 10,
          left: 40,
          top: 20,

          child: Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFEE9E8E),
                    Color(0xFF190933),
                  ],
                ),
                shape: BoxShape.circle),
          ),
        ),

        Positioned(
          // height: 10,
          left: -60,
          top: -90,

          child: Container(
            height: 190,
            width: 190,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFEE9E8E),
                    Color(0xFF190933),
                  ],
                ),
                shape: BoxShape.circle),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 90, left: 150),
          child: Column(
            children: [
              Text(
                "Register!",
                style: GoogleFonts.ubuntu(
                  color: Color(0xFFEE9E8E),
                  fontSize: 40,
                  fontWeight: FontWeight.w400,
                ),
              )
            ],
          ),
        ),
        //  SizedBox(height: 400,),

        SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Form(
              key: registerkeycl,
              child: Column(
                children: [
                  SizedBox(
                    height: 160,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Container(
                        height: 75,
                        child: TextFormField(
                          controller: namectr,
                          onChanged: (value) {
                            setState(() {
                              isnamecorrect =
                                  RegExp(r'^[a-zA-Z\s]+$').hasMatch(value);
                            });
                          },
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Name cannot  Be empty";
                            }
                            if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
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
                              hintStyle:
                                  GoogleFonts.ubuntu(color: Color(0xFFFFDBC3)),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(top: 1),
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
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Color(0xFF190933), width: 3)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color: isnamecorrect == false
                                        ? Colors.red
                                        : Colors.green,
                                  )),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Color.fromARGB(255, 173, 11, 133),
                                      width: 3)),
                              errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Color.fromARGB(255, 221, 21, 7),
                                      width: 3)),
                              suffixIcon: IconButton(
                                icon:
                                    Icon(Icons.clear, color: Color(0xFF190933)),
                                onPressed: () => namectr.clear(),
                              )),
                        )),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Container(
                        height: 75,
                        child: TextFormField(
                          controller: emailrctr,
                          onChanged: (value) {
                            setState(() {
                              isemailcorrect = RegExp(
                                      r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$")
                                  .hasMatch(value);
                            });
                          },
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
                            hintStyle:
                                GoogleFonts.ubuntu(color: Color(0xFFFFDBC3)),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(top: 1),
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
                                ? Icon(Icons.tab, color: Colors.transparent)
                                : Icon(Icons.done, color: Colors.transparent),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                    color: Color(0xFF190933), width: 3)),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: isemailcorrect == false
                                      ? Colors.red
                                      : Colors.green,
                                )),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                    color: Color.fromARGB(255, 173, 11, 133),
                                    width: 3)),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                    color: Color.fromARGB(255, 221, 21, 7),
                                    width: 3)),
                          ),
                        )),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 50,
                    ),
                    child: Container(
                      height: 75,
                      //width: 70,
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
                          children: const [
                            SizedBox(
                              width: 47,
                              child: Icon(
                                Icons.location_city_sharp,
                                size: 26,
                                color: Color(0xFF190933),
                                shadows: [
                                  BoxShadow(
                                    color: Colors.pink,
                                    offset: Offset(3, 3),
                                    blurRadius: 20,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 11),
                            Text(
                              'City',
                              style: TextStyle(
                                color: Color(0xFFEE9E8E),
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),

                        items: items
                            .map(
                              (item) => DropdownMenuItem<String>(
                                value: item,
                                child: Row(
                                  children: [
                                    const SizedBox(
                                      width: 50,
                                      child: Icon(
                                        Icons.location_city_sharp,
                                        size: 26,
                                        color: Color(0xFF190933),
                                        shadows: [
                                          BoxShadow(
                                            color: Color.fromARGB(
                                                255, 231, 94, 140),
                                            offset: Offset(3, 3),
                                            spreadRadius: 1,
                                            blurRadius: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      item,
                                      style: const TextStyle(
                                        color: Color(0xFF190933),
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),

                        /// ✅ NEW API
                        iconStyleData: const IconStyleData(
                          icon: Icon(Icons.arrow_drop_down, size: 30),
                          iconDisabledColor: Color(0xFFFFF5E0),
                        ),

                        buttonStyleData: ButtonStyleData(
                          height: 50,
                          width: 400,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: Color(0xFF190933),
                              width: 3,
                            ),
                            color: const Color(0xFFFFF5E0),
                          ),
                          elevation: 2,
                        ),

                        menuItemStyleData: const MenuItemStyleData(
                          height: 40,
                          padding: EdgeInsets.symmetric(horizontal: 14),
                        ),

                        dropdownStyleData: DropdownStyleData(
                          maxHeight: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: const Color(0xFFFFF5E0),
                          ),
                          elevation: 8,
                          offset: const Offset(0, -8),

                          /// ✅ scrollbar (المكان الصحيح)
                          scrollbarTheme: ScrollbarThemeData(
                            radius: const Radius.circular(40),
                            thickness: MaterialStateProperty.all<double>(6),
                            thumbVisibility:
                                MaterialStateProperty.all<bool>(true),
                          ),
                        ),
                      )),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Container(
                        height: 75,
                        child: TextFormField(
                          controller: phonectr,
                          onChanged: (value) {
                            setState(() {
                              isphonecorrect =
                                  RegExp(r'^(?:-?(?:0|[1-9][0-9]*))$')
                                      .hasMatch(value);
                            });
                          },
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "phonne cannot  Be empty";
                            }
                            if (!RegExp(r'^(?:-?(?:0|[1-9][0-9]*))$')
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
                              hintStyle:
                                  GoogleFonts.ubuntu(color: Color(0xFFFFDBC3)),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(top: 1),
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
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Color(0xFF190933), width: 3)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color: isphonecorrect == false
                                        ? Colors.red
                                        : Colors.green,
                                  )),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Color.fromARGB(255, 173, 11, 133),
                                      width: 3)),
                              errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Color.fromARGB(255, 221, 21, 7),
                                      width: 3)),
                              suffixIcon: IconButton(
                                icon:
                                    Icon(Icons.clear, color: Color(0xFF190933)),
                                onPressed: () => namectr.clear(),
                              )),
                        )),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Container(
                      height: 75,
                      child: TextFormField(
                        obscureText: isVisibler,
                        controller: passwordrctr,
                        onChanged: (value) {
                          setState(() {
                            ispasswordcorrect =
                                RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value);
                          });
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "passwored cannot be empty";
                          }
                          if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value)) {
                            return "please enter correct password";
                          }
                          return null;
                        },
                        style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                          //fontWeight: FontWeight.w100
                        ),
                        decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: GoogleFonts.ubuntu(
                              color: Color(0xFFEE9E8E),
                              fontSize: 30,
                              fontWeight: FontWeight.w400),
                          hintText: "enter password",
                          hintStyle:
                              GoogleFonts.ubuntu(color: Color(0xFFFFDBC3)),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(
                              width: 70,
                              child: Icon(
                                Icons.lock,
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
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isVisibler = !isVisibler;
                              });
                            },
                            icon: isVisibler
                                ? Icon(
                                    Icons.visibility_off,
                                    color: Color.fromARGB(255, 241, 158, 230),
                                  )
                                : Icon(
                                    Icons.visibility,
                                    color: Color.fromARGB(255, 241, 158, 230),
                                  ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide:
                                BorderSide(color: Color(0xFF190933), width: 3),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: ispasswordcorrect == false
                                    ? Colors.red
                                    : Colors.green,
                              )),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 173, 11, 133),
                                  width: 3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 221, 21, 7),
                                  width: 3)),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 50),
                    child: Container(
                      height: 75,
                      child: TextFormField(
                        obscureText: isConfirm,
                        style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                        ),
                        controller: ConfirmepasswordC,
                        validator: (value) {
                          if (ConfirmepasswordC.text != passwordrctr.text) {
                            return "Password don't match";
                          }
                          return null;
                        },
                        onSaved: (value) {
                          ConfirmepasswordC.text = value!;
                        },
                        decoration: InputDecoration(
                            labelStyle: GoogleFonts.ubuntu(
                              color: Color(0xFFEE9E8E),
                              fontSize: 20,
                              fontWeight: FontWeight.w200,
                            ),
                            hintStyle:
                                GoogleFonts.ubuntu(color: Color(0xFFFFDBC3)),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(top: 1),
                              child: SizedBox(
                                width: 70,
                                child: Icon(
                                  Icons.lock,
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
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isConfirm = !isConfirm;
                                });
                              },
                              icon: isConfirm
                                  ? Icon(
                                      Icons.visibility_off,
                                      color: Color.fromARGB(255, 241, 158, 230),
                                    )
                                  : Icon(
                                      Icons.visibility,
                                      color: Color.fromARGB(255, 241, 158, 230),
                                    ),
                            ),
                            hintText: "Pssaword",
                            labelText: "Confirm Password",
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color(0xFF190933), width: 3),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color(0xFF190933), width: 2),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color(0xFF190933), width: 2),
                              borderRadius: BorderRadius.circular(13),
                            )),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      height: 70,
                      width: 300,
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
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(colors: [
                            Color(0xFFEE9E8E),
                            Color(0xFF190933),
                            //Color(0xFFFFDBC3),
                            // Color(0xFFFFF5E0),
                          ])),
                      child: CupertinoButton(
                        child: Text(
                          'Sign up',
                          style: GoogleFonts.ubuntu(
                              color: Colors.white, fontSize: 16),
                        ),
                        onPressed: () async {
                          if (registerkeycl.currentState!.validate()) {
                            dynamic credentials =
                                await _authServiceStudent.registerStudent(
                              emailrctr.text.trim(),
                              passwordrctr.text.trim(),
                            );
                            if (credentials == null) {
                              const snacKBar = SnackBar(
                                  content: Text("check your contact details"));
                            } else {
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => welcome()));
                              const snacKBar = SnackBar(
                                content: Text("Create compte with succes"),
                                backgroundColor: Color(0xFF190933),
                              );
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(snacKBar);
                              Student student = Student(
                                  name: namectr.text,
                                  email: emailrctr.text,
                                  city: global.selectville1,
                                  phone: phonectr.text,
                                  uid: _firebaseAuth.currentUser!.uid);
                              _authServiceStudent.createStudentDocument(
                                  _firebaseAuth.currentUser!.uid, student);
                            }
                          }
                        },
                      ),
                    ),
                  ),
                ],
              )),
        ),
      ]),
    );
  }
}
