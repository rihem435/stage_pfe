
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/employeur/addoffer.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';

final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

class homeoff extends KFDrawerContent  {
  User user = _firebaseAuth.currentUser!;
  @override
  State<homeoff> createState() => _homeoffState();
}

class _homeoffState extends State<homeoff> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
            IconButton(onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
            Padding(
              padding: const EdgeInsets.all(80),
              child: Text('Home',style: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFF5E0),
                                                  fontSize: 30),),
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => loginof()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
      body: Container(
        child: Column(children: [
         
          Stack(
            children: [
              Container(
                height: 732,
       
                child: StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection('offre')
                      //.doc(widget.user.uid)
                      .where('uid', isEqualTo: widget.user.uid)
                      .snapshots(),
                  builder: (context, AsyncSnapshot snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          return 
                             Column(
                              children: [
                                Padding(
                            padding:
                                const EdgeInsets.only(top: 50, right: 20, left: 20),
                               child: Container(
                                    height: 60,
                                    color: Color.fromARGB(255, 172, 173, 173),
                                    child: ListTile(
                                        title:
                                            Text(snapshot.data!.docs[index]['name']),
                                        subtitle: Text(
                                            snapshot.data!.docs[index]['describe']),
                                        trailing: IconButton(
                                          icon: Icon(
                                            Icons.edit,
                                            color: Color.fromARGB(255, 235, 107, 107),
                                          ),
                                          onPressed: () {},
                                        ))),),
                                                   
                             
                              ],
                            );
                          
                          
         
                        },
                        
                      );
                    } else {
                      return Container(
                        color: Colors.white,
                      );
                    }
                  },
                ),
              ),
               Positioned(
                left: 160,
                top: 650,

                 child: Container(
                             child: IconButton(
                  icon: Icon(
                    Icons.add_circle,
                    color: Color.fromARGB(255, 218, 13, 81),
                    size: 60,
                  ),
                  onPressed: () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => addof()));
                  },
                             ),
                           ),
               )  
            ],
          ),
                  
          
        ]),
      ),
    );
  }
}
