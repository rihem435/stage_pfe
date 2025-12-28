import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:stagepfe/pages/employeur/test.dart';
import 'package:stagepfe/pages/etudiant/welcome.dart';
import 'package:stagepfe/pages/img.dart';
import 'package:stagepfe/services/service_offreur.dart';
import 'package:stagepfe/utils/global.dart';
import '../../models/offre.dart';

ServOffreur _ServiceOffreur = ServOffreur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
final offrekeycl = GlobalKey<FormState>();

TextEditingController describectr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController salaryctr = TextEditingController();
TextEditingController cityctr = TextEditingController();
TextEditingController _starttime = TextEditingController();
TextEditingController _endtime = TextEditingController();
TextEditingController _date = TextEditingController();

class addOf extends StatefulWidget {
  User user = _firebaseAuth.currentUser!;

  @override
  State<addOf> createState() => _addOfState();
}

class _addOfState extends State<addOf> {
  String? selectValue;
  final List<String> items = ['Kairouan', 'Sousse', 'Monastir', 'Nabeul'];
  bool isdescribecorrect = false;
  bool isnamecorrect = false;
  bool issalarycorrect = false;
  bool iscitycorrect = false;
  File? image;
  late String _imageUrl;

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker _picker = ImagePicker();
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
        sendData();
      });
    }
  }

  Future<void> sendData() async {
    var storageImage = FirebaseStorage.instance.ref().child(image!.path);
    var task = storageImage.putFile(image!);

    _imageUrl = await (await task).ref.getDownloadURL();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(90),
              child: Text('Add offer'),
            ),
          ],
        ),
      ),
      body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('offreur')
              .doc(widget.user.uid)
              .snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFEE9E8E),
                          radius: 60,
                          backgroundImage:
                              image != null ? FileImage(image!) : null,
                          child: image == null
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 1),
                                  child: Image(
                                    image: AssetImage("assets/job1.png"),
                                  ),
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 10,
                          right: 5,
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title:
                                          Center(child: Text("Choose option")),
                                      content: SingleChildScrollView(
                                        child: Row(
                                          children: [
                                            InkWell(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 10),
                                                child: Row(
                                                  children: [
                                                    IconButton(
                                                      icon: Icon(Icons.camera),
                                                      onPressed: () {
                                                        _pickImage(
                                                            ImageSource.camera);
                                                      },
                                                    ),
                                                    SizedBox(width: 3),
                                                    Text("Camera")
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 20),
                                            InkWell(
                                              child: Row(
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.image),
                                                    onPressed: () {
                                                      _pickImage(
                                                          ImageSource.gallery);
                                                    },
                                                  ),
                                                  SizedBox(width: 3),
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
                              size: 35,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Form(
                              key: offrekeycl,
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 30,
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 40),
                                      child: Container(
                                          height: 70,
                                          child: TextFormField(
                                            controller: namectr,
                                            onChanged: (value) {
                                              setState(() {
                                                isnamecorrect =
                                                    RegExp(r'^[a-zA-Z0-9\s]+$')
                                                        .hasMatch(value);
                                              });
                                            },
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return "Name cannot  Be empty";
                                              }
                                              if (!RegExp(r'^[a-zA-Z0-9\s]+$')
                                                  .hasMatch(value)) {
                                                return "please enter  your Name";
                                              }
                                              return null;
                                            },
                                            style: GoogleFonts.pacifico(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 20,
                                            ),
                                            decoration: InputDecoration(
                                              labelText: "Name",
                                              labelStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 30,
                                                  fontWeight: FontWeight.w400),
                                              hintText: "Add a title ",
                                              hintStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFDBC3)),
                                              prefixIcon: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 1),
                                                child: SizedBox(
                                                  width: 70,
                                                  child: Icon(
                                                    Icons.title,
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
                                                    color:
                                                        isnamecorrect == false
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
                                          ))),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 40),
                                      child: Container(
                                          height: 70,
                                          child: TextFormField(
                                            controller: describectr,
                                            onChanged: (value) {
                                              setState(() {
                                                isdescribecorrect =
                                                    RegExp(r'^[a-zA-Z0-9\s]+$')
                                                        .hasMatch(value);
                                              });
                                            },
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return " cannot  Be empty";
                                              }
                                              if (!RegExp(r'^[a-zA-Z0-9\s]+$')
                                                  .hasMatch(value)) {
                                                return "please enter  your describe";
                                              }
                                              return null;
                                            },
                                            style: GoogleFonts.pacifico(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 20,
                                            ),
                                            decoration: InputDecoration(
                                              labelText: "Describe",
                                              labelStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 30,
                                                  fontWeight: FontWeight.w400),
                                              hintText:
                                                  "Enter your describe of job",
                                              hintStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFDBC3)),
                                              prefixIcon: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 1),
                                                child: SizedBox(
                                                  width: 70,
                                                  child: Icon(
                                                    Icons.description,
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
                                                    color: isdescribecorrect ==
                                                            false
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
                                          ))),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 40),
                                    child: Container(
                                      height: 75,
                                      child: TextFormField(
                                        controller: _date,
                                        decoration: InputDecoration(
                                          labelText: "Date",
                                          labelStyle: GoogleFonts.ubuntu(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 26,
                                              fontWeight: FontWeight.w500),
                                          hintText: "Enter the date here",
                                          hintStyle: GoogleFonts.ubuntu(
                                              color: Color(0xFFFFDBC3)),
                                          suffixIcon: Icon(
                                            Icons.calendar_today_outlined,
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
                                                  BorderRadius.circular(15),
                                              borderSide: BorderSide(
                                                  color: Color(0xFF190933),
                                                  width: 3)),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              borderSide: BorderSide(
                                                  color: Color.fromARGB(
                                                      255, 173, 11, 133),
                                                  width: 3)),
                                        ),
                                        onTap: () async {
                                          DateTime? pickeddate =
                                              await showDatePicker(
                                                  context: context,
                                                  initialDate: DateTime.now(),
                                                  firstDate: DateTime(2000),
                                                  lastDate: DateTime(2100));
                                          if (pickeddate != null) {
                                            setState(() {
                                              _date.text =
                                                  DateFormat('dd-MM-yyyy')
                                                      .format(pickeddate);
                                            });
                                          }
                                        },
                                        style: GoogleFonts.pacifico(
                                          color: Color(0xFFEE9E8E),
                                          fontSize: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        right: 40, left: 40),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: 75,
                                          width: 150,
                                          child: TextFormField(
                                            controller: _starttime,
                                            decoration: InputDecoration(
                                              labelText: "Start Time",
                                              labelStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w400),
                                              hintText: "00:00",
                                              hintStyle: GoogleFonts.ubuntu(
                                                color: Color(0xFFFFDBC3),
                                              ),
                                              suffixIcon: Icon(
                                                Icons.access_time,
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
                                                      BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                      color: Color(0xFF190933),
                                                      width: 3)),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                      color: Color.fromARGB(
                                                          255, 173, 11, 133),
                                                      width: 3)),
                                            ),
                                            onTap: () async {
                                              final TimeOfDay? picked =
                                                  await showTimePicker(
                                                      initialEntryMode:
                                                          TimePickerEntryMode
                                                              .input,
                                                      context: context,
                                                      initialTime:
                                                          TimeOfDay.now());
                                              if (picked != null) {
                                                setState(() {
                                                  _starttime.text =
                                                      picked.format(context);
                                                });
                                              }
                                            },
                                            style: GoogleFonts.pacifico(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          height: 75,
                                          width: 150,
                                          child: TextFormField(
                                            controller: _endtime,
                                            decoration: InputDecoration(
                                              labelText: "End Time",
                                              labelStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w400),
                                              hintText: "00:00",
                                              hintStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFbcbcbc)),
                                              suffixIcon: Icon(
                                                Icons.access_time,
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
                                                      BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                      color: Color(0xFF190933),
                                                      width: 3)),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                      color: Color.fromARGB(
                                                          255, 173, 11, 133),
                                                      width: 3)),
                                            ),
                                            onTap: () async {
                                              final TimeOfDay? pickedend =
                                                  await showTimePicker(
                                                      initialEntryMode:
                                                          TimePickerEntryMode
                                                              .input,
                                                      context: context,
                                                      initialTime:
                                                          TimeOfDay.now());
                                              if (pickedend != null) {
                                                setState(() {
                                                  _endtime.text =
                                                      pickedend.format(context);
                                                });
                                              }
                                            },
                                            style: GoogleFonts.pacifico(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 40),
                                      child: Container(
                                          height: 70,
                                          child: TextFormField(
                                            controller: salaryctr,
                                            onChanged: (value) {
                                              setState(() {
                                                issalarycorrect =
                                                    RegExp(r'^[a-zA-Z0-9\s]+$')
                                                        .hasMatch(value);
                                              });
                                            },
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return "salary cannot  Be empty";
                                              }
                                              if (!RegExp(r'^[a-zA-Z0-9\s]+$')
                                                  .hasMatch(value)) {
                                                return "please enter  your salary";
                                              }
                                              return null;
                                            },
                                            style: GoogleFonts.pacifico(
                                              color: Color(0xFFEE9E8E),
                                              fontSize: 20,
                                            ),
                                            decoration: InputDecoration(
                                              labelText: "Salary",
                                              labelStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFEE9E8E),
                                                  fontSize: 30,
                                                  fontWeight: FontWeight.w400),
                                              hintText: "Enter your salary",
                                              hintStyle: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFDBC3)),
                                              prefixIcon: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 1),
                                                child: SizedBox(
                                                  width: 70,
                                                  child: Icon(
                                                    Icons.money_sharp,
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
                                                    color:
                                                        issalarycorrect == false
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
                                          ))),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Container(
                                      height: 70,
                                      //width: 70,
                                      child: DropdownButtonHideUnderline(
                                          child: DropdownButton2(
                                        value: selectValue,
                                        isExpanded: false,
                                        onChanged: (value) {
                                          setState(() {
                                            selectValue = value as String;
                                            global.selectville = selectValue!;
                                          });
                                        },
                                        iconStyleData: const IconStyleData(
                                          icon: Icon(Icons.arrow_drop_down,
                                              size: 30),
                                          iconDisabledColor: Color(0xFFFFF5E0),
                                        ),
                                        buttonStyleData: ButtonStyleData(
                                          height: 50,
                                          width: 400,
                                          padding: const EdgeInsets.only(
                                              left: 14, right: 14),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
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
                                          padding: EdgeInsets.only(
                                              left: 14, right: 14),
                                        ),
                                        dropdownStyleData: DropdownStyleData(
                                          maxHeight: 700,
                                          width: 200,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            color: const Color(0xFFFFF5E0),
                                          ),
                                          elevation: 8,
                                          offset: const Offset(0, -8),

                                          /// ✅ scrollbar هنا
                                          scrollbarTheme: ScrollbarThemeData(
                                            radius: const Radius.circular(40),
                                            thickness: MaterialStateProperty
                                                .all<double>(6),
                                            thumbVisibility:
                                                MaterialStateProperty.all<bool>(
                                                    true),
                                          ),
                                        ),
                                        items: items
                                            .map((item) =>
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
                                                      ),
                                                    ],
                                                  ),
                                                ))
                                            .toList(),
                                      )),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Container(
                                      height: 70,
                                      width: 322,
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
                                            'post this job',
                                            style: GoogleFonts.ubuntu(
                                                color: Colors.white,
                                                fontSize: 16),
                                          ),
                                          onPressed: () => onSubmit(context,
                                              offrekeycl, image, user)),
                                    ),
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            } else {
              return Container(
                color: Colors.red,
              );
            }
          }),
    );
  }

  void onSubmit(context, keyForm, file, user) async {
    if (keyForm.currentState!.validate()) {
      Navigator.pop(context);
      const snackBar = SnackBar(
        content: Text(
          "Job added with success",
          style: TextStyle(fontSize: 26),
        ),
        backgroundColor: Color.fromARGB(255, 248, 109, 195),
        behavior: SnackBarBehavior.floating,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      String _imageUrl = await _ServiceOffreur.uploadFile(file);
      Offre offre = Offre(
          imageURL: _imageUrl,
          name: namectr.text,
          describe: describectr.text,
          salary: salaryctr.text,
          date: _date.text,
          starttime: _starttime.text,
          endtime: _endtime.text,
          city: global.selectville,
          nomoffreur: global.nomoffreur,
          //lieu: lieuctr.text,
          uid: _firebaseAuth.currentUser!.uid);
      _ServiceOffreur.createOffer(_firebaseAuth.currentUser!.uid, offre);
    }
  }
}
