import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Home",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.person_2_rounded,
              color: Colors.black,
              size: 25,
            ),
          ),
        ],
      ),
      body: Container(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "Find a job here! ",
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  height: 55,
                ),
                Container(
                  width: 380,
                  height: 60,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 35, vertical: 5),
                  decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFFF4CD8C), width: 1),
                      boxShadow: const [
                        BoxShadow(
                            color: Color(0xFFF4CD8C),
                            blurRadius: 10,
                            offset: Offset(1, 1)),
                      ],
                      color: Colors.white,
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
                                label: Text("Search",
                                    style: GoogleFonts.ubuntu(
                                      color: Colors.black,
                                    )),
                                border: InputBorder.none,
                                suffixIcon: Icon(Icons.search)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 50,),
            Container(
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
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: Row(
                        children: [Text("Offre 11")],
                      ),
                    ),
                  ),
                   InkWell(
                    onTap: () {},
                    child: Container(
                      height: 160,
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: Row(
                        children: [Text("Offre 1")],
                      ),
                    ),
                  ),
                   InkWell(
                    onTap: () {},
                    child: Container(
                      height: 160,
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: Row(
                       
                        children: [
                          Container(height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            image:DecorationImage(image: AssetImage("assets/studentt.png")) ),),
                          
                          
                          
                          
                          
                          Text("Offre 1"),
                        
                        
                        
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}