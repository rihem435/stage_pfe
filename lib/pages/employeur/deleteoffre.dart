import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:stagepfe/services/service_offreur.dart';

class deletRendezVous extends StatefulWidget {
 final String adTutor;
  const deletRendezVous({ required this.adTutor
   }) ;

  @override
  State<deletRendezVous> createState() => _deletRendezVousState();
}
ServOffreur  _authServiceOffreur = ServOffreur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
class _deletRendezVousState extends State<deletRendezVous> {
   final _regisKey = GlobalKey<FormState>();
    TextEditingController _nameCtrl = TextEditingController();
  @override
  
     
 
  
  Widget build(BuildContext context) {
    return AlertDialog(
      
      title: Text("Delete offer",style: TextStyle(color: Color(0xFF013C42),
      fontSize: 29,
      fontWeight: FontWeight.w600),),
      content: Text("Do you want to delete this offer"),
        actions:<Widget> [
          
          Center(
            child: Column(
              children: [
               
                Container(
                
                  child: CupertinoButton(
                     
                      color: Color.fromARGB(255, 223, 233, 234),



                    child: const Text('Cancel',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
                     onPressed: () async{
                   Navigator.pop(context);
                  
  }),
                ),
                SizedBox(height: 10,),
                 Container(
               
                child: CupertinoButton(
                 
                  color: Colors.red,



                child: const Text('Delet',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255),),),
                 onPressed: () async{
                  print("user = ${_firebaseAuth.currentUser!.uid}");
                  _authServiceOffreur.deleteOffre(widget.adTutor);
                    
                  Navigator.pop(context);
              
      }),
  ),
              ],
            ),
          ),
 
        ],
    );
  }
}