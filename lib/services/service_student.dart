import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import 'package:stagepfe/models/student.dart';

import '../models/demande.dart';
import '../models/offre.dart';

class ServStudent{
  final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;
   final FirebaseStorage _Storage =FirebaseStorage.instance;

  Student _userFirebaseStudent(User? firebaseUser){
    return Student(uid: firebaseUser!.uid);
  }
  Demande _userFirebaseDemande(User? firebaseUser) {
    return Demande(uid: firebaseUser!.uid);
  }
  
    Stream<Demande>? get demande {
    return _firebaseAuth.authStateChanges().map(_userFirebaseDemande);
  }
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future registerStudent(String email, String password) async{
    try{
      UserCredential endUserCredentiels = await _firebaseAuth
      .createUserWithEmailAndPassword(email: email, password: password);
      User firebaseUser = endUserCredentiels.user!;
      return _userFirebaseStudent(firebaseUser);

    } catch(e){
      print("account creation failed , reason :" + e.toString());
      return null;
    }
  }


  Future loginStudent(String login, String password) async{
    try{
      UserCredential endUserCredentiels = await _firebaseAuth
      .signInWithEmailAndPassword(email: login, password: password);
      User firebaseUser = endUserCredentiels.user!;
      return _userFirebaseStudent(firebaseUser);

    } catch(e){
      print("account creation failed , reason :" + e.toString());
      return null;
    }
  }

  Future createStudentDocument(String uid, Student nuser) async {
    try{
      await _firebaseFirestore
      .collection('student')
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
    User? student = await _firebaseAuth.currentUser;
    AuthCredential credential =
        EmailAuthProvider.credential(email: email, password: password);
    await student
        ?.reauthenticateWithCredential(credential)
        .then((value) => value.user?.delete());
  }

  Future deleteUser(String uid) async{
    try {
      _firebaseFirestore.collection("student").doc(uid).delete();
    } catch(e) {
      print(e);
    }
  }
  Future<QuerySnapshot> fetchstudent() async {
    print(
        'to str: ${_firebaseFirestore.collection('student').get().toString()}');
    return _firebaseFirestore.collection('student').get();
  }
   Future<QuerySnapshot> fetchstudentSp(String address) async {

    print( 'to str: ${_firebaseFirestore.
    collection('student')
    .where("address", isEqualTo:"sousse")
    .get()
    .toString()}');
    return _firebaseFirestore.
    collection('student')
    .where("address", isEqualTo:"sousse")
    .get();
  }
  Future createDemande(String uid, Demande muser) async{
    try{
      await _firebaseFirestore.collection('demande').add(muser.toJson());
    } catch(e) {
      print(e);
    }
  } 

  Future<String> uploadFile(file) async {
    Reference  reference = _Storage.ref().child('profil/${DateTime.now()}.png');
    UploadTask uploadTask = reference.putFile(file);
    TaskSnapshot taskSnapshot = await uploadTask;
    return await taskSnapshot.ref.getDownloadURL();
      }
Future deletedemandee(String uid,) async {
    try {
      _firebaseFirestore
          .collection('demande')
          .doc(uid)
          .delete();
    } catch (e) {
      print(e);
    }
  }
  

}