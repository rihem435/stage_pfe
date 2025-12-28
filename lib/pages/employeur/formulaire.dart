


import 'dart:io';
import 'package:stagepfe/utils/global.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';

import '../../models/offre.dart';
import '../../services/service_offreur.dart';

ServOffreur _authServiceOffreur = ServOffreur();
FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
class postDialog{
  
   User user = _firebaseAuth.currentUser!;

  postDialog(user);
final _keyForm = GlobalKey<FormState>();
    TextEditingController _nameCtrl = TextEditingController();
  void showpostDialog(BuildContext context, ImageSource source) async {
    
    XFile? _pickedFile = await ImagePicker().pickImage(source: source);
    File _file = File(_pickedFile!.path);
    
    showDialog(context: context, builder: (BuildContext context) {
      return SimpleDialog(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.6,
            margin:  EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8.0),),
              color: Colors.grey,
              image: DecorationImage(
                image: FileImage(_file),
                fit: BoxFit.cover,
                )
            ),
          ),
          Padding(padding:
          const EdgeInsets.all(8.0),
          child:
          Column(
            children: [
              Form(
                key: _keyForm,
                child: TextFormField(
                  maxLength: 20,
                  controller: _nameCtrl,
             decoration: InputDecoration(
                  
                  labelText: " Say something about this picture",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(11))),
                   validator: (value){
             if (value!.isEmpty) {
                                return 'Name cannot be empty';
                              }
                              if (!RegExp(
                                      r'^[a-z- A-Z]+$')
                                  .hasMatch(value)) {
                                return 'Please enter correct name';
                              }else
                              return null;
                            },
             ),
            
            
                
              ),
              Align(
                alignment: Alignment.centerRight,
                child:
              Wrap(
    children:[
      
               CupertinoButton(
             
              color: Color.fromARGB(255, 223, 233, 234),



            child: const Text('Cancel',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
             onPressed: () async{
           Navigator.pop(context);
          
  }),
  SizedBox(width: 20,), 
   CupertinoButton(
             
              color: Color.fromARGB(255, 47, 124, 131),



            child: const Text('Publish',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
             onPressed: () => onSubmit(context, _keyForm, _file, user)
           
          
  ),
    ]
              ),
              ),
            ]
          )
          ),
        ],
      );
    });
  }
  void onSubmit(context, keyForm, file,  user) async{
    if(keyForm.currentState!.validate()) {
      Navigator.of(context).pop();
       const snackBar = SnackBar(
       content: Text(
                                               "add post with succes"));
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(snackBar);

      String _imageUrl = await _authServiceOffreur.uploadFile(file);
     Offre  offer = Offre (
        name: _nameCtrl.text,
        imageURL: _imageUrl,
       // id: global.uidemployeur,
        uid: _firebaseAuth
        .currentUser!.uid
      );
      _authServiceOffreur.createOffer(
         _firebaseAuth.currentUser!.uid, offer);
                                            
    }
  }
}
