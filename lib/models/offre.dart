

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

Offre offreFromJson(String str) => Offre.fromJson(json.decode(str));
String offreToJson(Offre data) => json.encode(data.toJson());

class Offre{
  Offre({
     this.name,
     this.describe,
     this.salary,
   //  this.hours,
    // this.location,
     this.city,
     this.imageURL,
    // this.id,
     this.date,
     this.starttime,
     this.endtime,
     this.uid,
     this.nomoffreur,
  });
  String? name;
  String? describe;
  String? salary;
 // String? hours;
 // String? location;
  String? city;
  String? imageURL;
//  String? id;
  String? date;
  String? starttime;
  String? endtime;
  String? nomoffreur;
  String? uid;

  factory Offre.fromJson(Map<String, dynamic> Json) => Offre(
    name: Json["name"],
    describe: Json["describe"],
    salary: Json["salary"],
  //  hours: Json["hous"],
   // location: Json["location"],
    city: Json["city"],
    imageURL: Json["imageURL"],
  //  id: Json["id"],
    date: Json["date"],
    starttime: Json["starttime"],
    endtime: Json["endtime"],
    nomoffreur: Json["nomoffreur"],
    uid: Json["uid"],
  );

  Map<String, dynamic> toJson() =>{
    "name": name,
    "describe": describe,
    "salary": salary,
   // "hours": hours,
   // "location": location,
    "city": city,
    "imageURL": imageURL,
    //"id": id,
    "starttime": starttime,
    "endtime": endtime,
    "date": date,
    "nomoffreur": nomoffreur,
    "uid": uid,
  };
  factory Offre.fromDoc(DocumentSnapshot doc){
    return Offre(
    name: doc["name"],
    describe: doc["describe"],
    salary: doc["salary"],
   // hours: doc["hours"],
   // location: doc["location"],
    city: doc["city"],
    imageURL: doc["imageURL"],
   // id: doc["id"],
    starttime: doc["starttime"],
    endtime: doc["endtime"],
    date: doc["date"],
    nomoffreur: doc["nomoffreur"],
    uid: doc["uid"],
    );
  }
   
  


}