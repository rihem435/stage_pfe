import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
Demande demandeFromJson(String str) => Demande.fromJson(json.decode(str));
String demandeToJson(Demande data) => json.encode(data.toJson());



class Demande {
  Demande({
    this.nameOffreur,
    this.nameStudent,
    this.nameOffre,
    this.uidStudent,
    this.uidOffre,
    this.uid,
    this.phone,
    this.email, 
    this.city, 
   
  });
  String? nameOffreur;
  String? nameStudent;
  String? nameOffre;
  String? uidStudent;
  String? uidOffre;
  String? uid;
  String? phone;
 String ?email;
String ?city;

  factory Demande.fromJson(Map<String, dynamic> json) => Demande(
  nameOffreur: json["nameOffreur"],  
  nameStudent: json["nameStudent"],
  nameOffre: json["nameOffre"],
  uidStudent: json["uidStudent"],
  uidOffre: json["uidOffre"],
  uid: json["uid"],
  phone: json["phone"],
  email: json["email"],
  city: json["city"], 
  );
 
  Map<String, dynamic> toJson() => {
    "nameOffreure": nameOffreur,
    "nameStudent": nameStudent,
    "nameOffre": nameOffre,
    "uidStudent": uidStudent,
    "uidOffre": uidOffre,
    "uid": uid,
    "phone":phone,
    "email":email,
    "city":city,

     };
     factory Demande.fromDoc(DocumentSnapshot doc) {
      return Demande(nameStudent: doc['nameStudent'],
      nameOffreur: doc['nameOffreur'],
       nameOffre: doc['nameOffre'],
       uidStudent: doc['uidStudent'],
        uidOffre: doc['uidOffre'],
        uid: doc.id, 
        email: doc['email'], 
        phone: doc['phone'],
        city: doc['city'], 
         );
        }


}