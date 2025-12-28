import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide CarouselController;
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';

import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/pages/offre2.dart';

CarouselController _carouselController = new CarouselController();

class simple extends KFDrawerContent {
  @override
  State<simple> createState() => _simpleState();
}

class _simpleState extends State<simple> {
  final List<List> caffe = [
    ["Boutique", "assets/boutique.png", Color(0xFFEE9E8E), offre2()],
    ["Caffé", "assets/caffe.png", Color(0xFFEE9E8E), offre2()],
    ["patisserie", "assets/patisserie.png", Color(0xFFEE9E8E), offre2()],
    ["smartphone", "assets/smartphone.png", Color(0xFFEE9E8E), offre2()],
    ["supermarche", "assets/supermarche.png", Color(0xFFEE9E8E), offre2()],
    ["offre6", "assets/4.png", Color(0xFFEE9E8E), offre2()],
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
        body: Column(
          children: [
            SizedBox(
              height: 100,
            ),
            DefaultTabController(
                length: 6,
                child: Column(children: <Widget>[
                  ButtonsTabBar(
                    backgroundColor: Colors.blue[600],
                    unselectedBackgroundColor: Colors.white,
                    labelStyle: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                    unselectedLabelStyle: TextStyle(
                        color: Colors.blue[600], fontWeight: FontWeight.bold),
                    borderWidth: 1,
                    unselectedBorderColor: Colors.blue,
                    radius: 100,
                    tabs: [
                      Tab(
                        icon: Icon(Icons.shop),
                        text: "car",
                      ),
                      Tab(
                        icon: Icon(Icons.directions_transit),
                        text: "transit",
                      ),
                      Tab(
                        icon: Icon(Icons.directions_bike),
                        text: "transit",
                      ),
                      Tab(
                        icon: Icon(Icons.directions_car),
                        text: "transit",
                      ),
                      Tab(
                        icon: Icon(Icons.directions_transit),
                        text: "transit",
                      ),
                      Tab(
                        icon: Icon(Icons.directions_bike),
                        text: "transit",
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 200),
                        child: Text("Explore Categories",
                            style: GoogleFonts.ubuntu(
                              fontSize: 20,
                              color: Color(0xFF190933),
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Text("...",
                            style: GoogleFonts.ubuntu(
                              fontSize: 20,
                              color: Color(0xFF190933),
                            )),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                      height: 440,
                      child: CarouselSlider.builder(
                        itemCount: caffe.length,
                        itemBuilder: (context, index, realIndex) {
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => caffe[index][3]));
                            },
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: caffe[index][2],
                                borderRadius: BorderRadius.circular(23),
                                boxShadow: [
                                  BoxShadow(
                                      color: caffe[index][2],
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
                                          tag: "fgghh",
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 2, right: 30),
                                            child: Container(
                                              height: 230,
                                              width: 400,
                                              clipBehavior: Clip.hardEdge,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          23)),
                                              child: Image.asset(
                                                caffe[index][1],
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          )),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 230, left: 60, right: 30),
                                        child: Container(
                                          child: Text(
                                            caffe[index][0],
                                            style: GoogleFonts.ubuntu(
                                              color: Color(0xFF190933),
                                              fontSize: 30,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 320, left: 210),
                                        child: Container(
                                            height: 60,
                                            width: 60,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFFFDBC3),
                                              borderRadius:
                                                  BorderRadius.circular(25),
                                            ),
                                            child: TextButton(
                                              child: Text(
                                                "see",
                                              ),
                                              onPressed: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            caffe[curent][3]));
                                              },
                                            )),
                                      ),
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
                ])),
          ],
        ));
  }
}
