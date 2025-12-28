import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:stagepfe/services/service_offreur.dart';
import 'package:stagepfe/services/service_student.dart';

class deletDemandes extends StatefulWidget {
  final String adTutor;
  const deletDemandes({required this.adTutor});

  @override
  State<deletDemandes> createState() => _deletDemandesState();
}

ServStudent _authServiceOffreur = ServStudent();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

class _deletDemandesState extends State<deletDemandes> {
  final _regisKey = GlobalKey<FormState>();
  TextEditingController _nameCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "  Delete Demand",
        style: TextStyle(
            color: Color(0xFF013C42),
            fontSize: 29,
            fontWeight: FontWeight.w600),
      ),
      content: Text("Do you want to delete this Demand"),
      actions: <Widget>[
        Center(
          child: Column(
            children: [
              Container(
                height: 50,
                width: 200,
                child: CupertinoButton(
                    color: Color.fromARGB(255, 13, 92, 0),
                    child: const Text(
                      'Cancel',
                      style:
                          TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                    }),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                height: 50,
                width: 200,
                child: CupertinoButton(
                    color: Colors.red,
                    child: const Text(
                      'Delete',
                      style:
                          TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                    ),
                    onPressed: () async {
                      print("demande = ${_firebaseAuth.currentUser!.uid}");
                      _authServiceOffreur.deletedemandee(widget.adTutor);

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
