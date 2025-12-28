import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:stagepfe/pages/etudiant/login_etudiant.dart';


class Liste2 extends StatefulWidget {
  const Liste2({super.key});

  @override
  State<Liste2> createState() => _Liste2State();
}

class _Liste2State extends State<Liste2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: Text("Offres"),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 254, 213, 151),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login3()));
            },
          icon: Icon(Icons.logout))
        ],
      ),
      backgroundColor:   Color(0xFFFFDBC3),
      
      body: Container(
      
        child: Padding(
          padding: const EdgeInsets.only(top: 70),
          child: GridView.count(
            crossAxisCount: 2,
            childAspectRatio: .85,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            children: [
              InkWell(
                onTap: () {},
                child: Container(
                  height: 160,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: Row(
                    children: [Text("Kirouan")],
                  ),
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  height: 230,
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      Text("Sousse")
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  height: 230,
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: Row(
                    children: [Text("Monastir")],
                  ),
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  height: 230,
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: Row(
                    children: [Text("Nabeul")],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
