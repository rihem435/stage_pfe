import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart' hide CarouselController;
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';

import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/pages/offre2.dart';

CarouselController _carouselController = new CarouselController();

class simpleListe extends KFDrawerContent {
  @override
  State<simpleListe> createState() => _simpleListeState();
}

class _simpleListeState extends State<simpleListe> {
  final List<List> caffe = [
    [
      "Boutique",
      "assets/boutique.png",
      Color(0xFFEE9E8E),
      offre2(),
    ],
    [
      "Caffe",
      "assets/caffe.png",
      Color(0xFFEE9E8E),
      offre2(),
    ],
    [
      "patisserie",
      "assets/patisserie.png",
      Color(0xFFEE9E8E),
      offre2(),
    ],
    [
      "smartphone",
      "assets/smaetphone.png",
      Color(0xFFEE9E8E),
      offre2(),
    ],
    [
      "supermarche",
      "assets/supermarche.png",
      Color(0xFFEE9E8E),
      offre2(),
    ],
    [
      "offre6",
      "assets/4.png",
      Color(0xFFEE9E8E),
      offre2(),
    ],
  ];
  int curent = 0;
  dynamic _selectIndex = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: true,
        backgroundColor: Color(0xFFFFDBC3),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => login3()));
              },
              icon: Icon(Icons.logout))
        ],
      ),
      backgroundColor: Color(0xFFFFF5E0),
      body: Container(
          child: Center(
              child: Column(children: [
        Container(
          width: 380,
          height: 60,
          margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          decoration: BoxDecoration(
              // border: Border.all(color: Color(0xFF190933), width: 1),
              boxShadow: const [
                BoxShadow(
                  color: Color(0xFFFFDBC3),
                  blurRadius: 10,
                  offset: Offset(1, 1),
                )
              ],
              color: Color(0xFFFFDBC3),
              borderRadius: const BorderRadius.all(Radius.circular(20))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                  child: Container(
                margin: EdgeInsets.only(left: 10),
                child: TextFormField(
                  keyboardType: TextInputType.text,
                  maxLines: 1,
                  decoration: InputDecoration(
                      label: Text(
                        "search",
                        style: GoogleFonts.ubuntu(
                          color: Color(0xFF190933),
                        ),
                      ),
                      border: InputBorder.none,
                      suffixIcon: Icon(Icons.search)),
                ),
              ))
            ],
          ),
        ),
        //  SizedBox(height: 10,),
        Text("Catégorie",
            style: GoogleFonts.ubuntu(
              fontSize: 40,
              color: Color(0xFF190933),
            )),
        SizedBox(
          height: 20,
        ),
        Container(
          height: 540,
          child: CarouselSlider(
            carouselController: _carouselController,
            options: CarouselOptions(
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              scrollDirection: Axis.vertical,
              height: 100,
              enlargeFactor: 0.46,
              // aspectRatio: 16/9,
              viewportFraction: 0.50,
              enlargeCenterPage: true,
              pageSnapping: true,
              onPageChanged: (index, reason) {
                setState(() {
                  curent = index;
                });
              },
            ),
            items: caffe.map((caf) {
              return Builder(builder: (BuildContext context) {
                return InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => caffe[curent][3]));
                    },
                    child: GestureDetector(
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: caf[2],
                          borderRadius: BorderRadius.circular(23),
                          boxShadow: [
                            BoxShadow(
                                color: caf[2],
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
                                      padding:
                                          const EdgeInsets.only(right: 150),
                                      child: Container(
                                        height: 230,
                                        width: 390,
                                        clipBehavior: Clip.hardEdge,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(23)),
                                        child: Image.asset(
                                          caf[1],
                                          height: 50,
                                          width: 50,
                                        ),
                                      ),
                                    )),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 100, left: 250),
                                  child: Container(
                                    clipBehavior: Clip.hardEdge,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(23)),
                                    child: Text(
                                      caf[0],
                                      style: GoogleFonts.ubuntu(
                                          color: Color(0xFF190933),
                                          fontSize: 29,
                                          fontWeight: FontWeight.w100),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 170, left: 330),
                                  child: Container(
                                      height: 50,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFFFDBC3),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      child: TextButton(
                                        child: Text(
                                          "see",
                                        ),
                                        onPressed: () {},
                                      )),
                                )
                              ],
                            )
                          ],
                        )),
                      ),
                    ));
              });
            }).toList(),
          ),
        ),
      ]))),
    );
  }
}
