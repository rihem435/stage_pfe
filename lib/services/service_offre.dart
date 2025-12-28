import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


import '../models/offre.dart';

class ServOffre{
  final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;

  Offre _userFirebaseUser(User? firebaseUser){
    return Offre(uid: firebaseUser!.uid);
  }
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
  
  Future createOffreDocument(String uid, Offre nuser) async {
    try{
      await _firebaseFirestore
      .collection('offre')
      .doc(uid)
      .set(nuser.toJson());
    }catch(e){
      print(e);
    }
  }
}