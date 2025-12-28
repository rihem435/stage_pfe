import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:stagepfe/pages/ff.dart';
import 'package:stagepfe/pages/homee.dart';
import 'package:stagepfe/pages/list.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/offre1.dart';
import 'package:stagepfe/pages/offre2.dart';




GlobalKey<CurvedNavigationBarState> navig = GlobalKey();

class navoff extends StatefulWidget {
  const navoff({super.key});

  @override
  State<navoff> createState() => _navoffState();
}

class _navoffState extends State<navoff> {
  int index = 0;
  List Screen = [
    lists(),
    profil2(),
    offre2(),
    homee()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screen[index],
     

     bottomNavigationBar: CurvedNavigationBar(
      key: navig,
      index:index,
      backgroundColor: Colors.transparent,
      color:   Color(0xFFEE9E8E),
       buttonBackgroundColor:  Color(0xFFEE9E8E),
      animationDuration: Duration(milliseconds: 500),
      animationCurve: Curves.easeIn,
      height: 60,
      onTap: (index) => setState(() {
        this.index = index ;
      }) ,
      items:[
          Icon(Icons.home,color: Colors.white,),
          Icon(Icons.message,color: Colors.white,),
          Icon(Icons.search,color: Colors.white,),
          Icon(Icons.person,color: Colors.white,),
 ]),

    );
  }
}