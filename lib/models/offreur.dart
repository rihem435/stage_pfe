

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

Offreur offreurFromJson(String str) => Offreur.fromJson(json.decode(str));
String offreurToJson(Offreur data) => json.encode(data.toJson());

class Offreur{
  Offreur({
     this.nom,
     this.email,
     this.Phone,
    // this.Business,
     this.city,
     this.uid
  });
  String? nom;
  String? email;
  String? city;
 // String? Business;
  String? Phone;
  String? uid;
  factory Offreur.fromJson(Map<String, dynamic> Json) => Offreur(
    nom: Json["nom"],
    email: Json["email"],
    Phone: Json["phone"],
   // Business: Json["Business"],
   city: Json["city"],
    uid: Json["uid"],
  );

  Map<String, dynamic> toJson() =>{
    "nom": nom,
    "email": email,
    //"Business": Business,
    "phone" : Phone,
    "city" : city,
    "uid": uid,
  };
  factory Offreur.fromDoc(DocumentSnapshot doc){
    return Offreur(
    nom: doc["nom"],
    email: doc["email"],
   // Business: doc["Business"],
    Phone: doc["phone"],
    city: doc["city"],
    uid: doc["uid"],
    );
  }
   
  


}