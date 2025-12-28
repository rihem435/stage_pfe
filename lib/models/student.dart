

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

Student studentFromJson(String str) => Student.fromJson(json.decode(str));
String studentToJson(Student data) => json.encode(data.toJson());

class Student{
 Student({
     this.name,
     this.city,
     this.email,
     this.phone,
     this.uid
  });
  String? name;
  String? city;
  String? email;
  String? phone;
  String? uid;

  factory Student.fromJson(Map<String, dynamic> Json) => Student(
    name: Json["name"],
    city: Json["city"],
    email: Json["email"],
    phone: Json["phone"],
    uid: Json["uid"],
  );

  Map<String, dynamic> toJson() =>{
    "name": name,
    "city": city,
    "email": email,
    "phone" : phone,
    "uid": uid,
  };
  factory Student.fromDoc(DocumentSnapshot doc){
    return Student(
    name: doc["name"],
    city: doc["city"],
    email: doc["email"],
    phone: doc["phone"],
    uid: doc["uid"],
    );
  }
   
  


}