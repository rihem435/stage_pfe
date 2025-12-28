import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:stagepfe/utils/global.dart';
import 'package:stagepfe/models/offreur.dart';

import '../models/offre.dart';

class ServOffreur{
  final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;
  final FirebaseStorage _Storage =FirebaseStorage.instance;
   
  Offreur _userFirebaseOffreur(User? firebaseUser){
    return Offreur(uid: firebaseUser!.uid);
  }
  Offre _userFirebaseOffer(User? firebaseUser) {
    return Offre(uid: firebaseUser!.uid);
  }
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future registeroffreur(String email, String password) async{
    try{
      UserCredential endUserCredentiels = await _firebaseAuth
      .createUserWithEmailAndPassword(email: email, password: password);
      User firebaseUser = endUserCredentiels.user!;
      return _userFirebaseOffreur(firebaseUser);

    } catch(e){
      print("account creation failed , reason :" + e.toString());
      return null;
    }
  }


  Future loginoffreur(String login, String password) async{
    try{
      UserCredential endUserCredentiels = await _firebaseAuth
      .signInWithEmailAndPassword(email: login, password: password);
      User firebaseUser = endUserCredentiels.user!;
      return _userFirebaseOffreur(firebaseUser);

    } catch(e){
      print("account creation failed , reason :" + e.toString());
      return null;
    }
  }
  Future createOffer(String uid, Offre muser) async{
    try {
      await _firebaseFirestore.collection('offre').add(muser.toJson());
    } catch(e) {
print(e);
    }
  }

  Future createOffreurDocument(String uid, Offreur nuser) async {
    try{
      await _firebaseFirestore
      .collection('offreur')
      .doc(uid)
      .set(nuser.toJson());
    }catch(e){
      print(e);
    }
  }
   
 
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
  Future<void> deleteUserAccount(String email, String password) async {
    User? user = await _firebaseAuth.currentUser;
    AuthCredential credential =
        EmailAuthProvider.credential(email: email, password: password);
    await user
        ?.reauthenticateWithCredential(credential)
        .then((value) => value.user?.delete());
  }

  Future deleteBoss(String uid) async {
    try {
      _firebaseFirestore.
      collection('offreur')
      .doc(uid)
      .delete();
    } catch (e) {
      print(e);
    }
  }
  Future<String> uploadFile(file) async {
    Reference  reference = _Storage.ref().child('Offer/${DateTime.now()}.png');
    UploadTask uploadTask = reference.putFile(file);
    TaskSnapshot taskSnapshot = await uploadTask;
    return await taskSnapshot.ref.getDownloadURL();
      }

   Future<QuerySnapshot> fetchoffre(String uidOffre) async {
    print(
        'to str: ${_firebaseFirestore.collection('offre')
        .where("uid", isEqualTo: global.uid)
        .get()
        .toString()}');
    return _firebaseFirestore
    .collection('offre')
    .where("uid", isEqualTo: global.uid)
    .get();
  } 
Future deleteOffre(String uid,) async {
    try {
      _firebaseFirestore
          .collection('offre')
          .doc(uid)
          .delete();
    } catch (e) {
      print(e);
    }
  }

   Future<QuerySnapshot> fetchoffresoussesp(String city) async {

    print( 'to str: ${_firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Souse")
    .get()
    .toString()}');
    return _firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Sousse")
    .get();
  }
  
  Future<QuerySnapshot> fetchoffrekairouansp(String city) async {

    print( 'to str: ${_firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Kairouan")
    .get()
    .toString()}');
    return _firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Kairouan")
    .get();
  }
Future<QuerySnapshot> fetchoffremonastirsp(String city) async {

    print( 'to str: ${_firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Monastir")
    .get()
    .toString()}');
    return _firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Monastir")
    .get();
  }
  Future<QuerySnapshot> fetchoffrenabeulsp(String city) async {

    print( 'to str: ${_firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Nabeul")
    .get()
    .toString()}');
    return _firebaseFirestore.
    collection('offre')
    .where("city", isEqualTo:"Nabeul")
    .get();
  }

  Future deletedemande(
    String uid,
  ) async {
    try {
      _firebaseFirestore.collection('demande').doc(uid).delete();
    } catch (e) {
      print(e);
    }
  }
  }
 




