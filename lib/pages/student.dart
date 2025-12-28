import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart' hide CarouselController;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide CarouselController;
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';

CarouselController _carouselController = new CarouselController();

// ignore: must_be_immutable
class student extends KFDrawerContent {
  @override
  State<student> createState() => _studentState();
}

class _studentState extends State<student> {
  final List<List> student = [
    [
      "Kairouan",
      "assets/kairouan.png",
      Color(0xFFEE9E8E),
    ],
    [
      "Sousse",
      "assets/sousse.png",
      Color(0xFFEE9E8E),
    ],
    [
      "Monastir",
      "assets/monastir.png",
      Color(0xFFEE9E8E),
    ]
  ];
  int curent = 0;
  dynamic _selectIndex = {};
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
                child: Text('Home'),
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
        backgroundColor: Color(0xFFFFF5E0),
        body: Column(children: [
          SizedBox(
            height: 50,
          ),
          Center(
            child: Text("Choose your city",
                style: GoogleFonts.ubuntu(
                  fontSize: 40,
                  color: Color(0xFF190933),
                )),
          ),
          SizedBox(
            height: 40,
          ),
          Container(
              height: 380,
              child: CarouselSlider.builder(
                itemCount: student.length,
                itemBuilder: (context, index, realIndex) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => student[index][3]));
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: student[index][2],
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                              color: student[index][2],
                              blurRadius: 40,
                              offset: Offset(3, 3))
                        ],
                      ),
                      child: SingleChildScrollView(
                          child: Column(
                        children: [
                          Stack(
                            children: [
                              Hero(
                                transitionOnUserGestures: true,
                                tag: "city",
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 190, left: 50, right: 30),
                                  child: Container(
                                    child: Text(
                                      student[index][0],
                                      style: GoogleFonts.pacifico(
                                        color: Color(0xFF190933),
                                        fontSize: 30,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      )),
                    ),
                  );
                },
                options: CarouselOptions(
                  // autoPlayAnimationDuration: const Duration(milliseconds: 800),
                  //scrollDirection: Axis.vertical,
                  height: 400,
                  // enlargeFactor: 0.46,
                  aspectRatio: 16 / 9,
                  viewportFraction: 0.70,
                  enlargeCenterPage: true,
                  pageSnapping: true,
                  onPageChanged: (index, reason) {
                    setState(() {
                      curent = index;
                    });
                  },
                ),
              )),
        ]));
  }
}
