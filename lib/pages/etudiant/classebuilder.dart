

import 'package:stagepfe/pages/employeur/profilof.dart';
import 'package:stagepfe/pages/ff.dart';
import 'package:stagepfe/pages/home.dart';
import 'package:stagepfe/pages/homee.dart';
import 'package:stagepfe/pages/list.dart';
import 'package:stagepfe/pages/liste3.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';

import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/editprofile_etudiant.dart';
import 'package:stagepfe/pages/etudiant/profile.dart';

import 'history.dart';
import 'listemployeur.dart';
import 'message/chathome.dart';

typedef T Constructor<T>();
final Map<String, Constructor<Object>> _constructors = <String, Constructor<Object>>{};
void register<T>(Constructor<T> constructor){
  _constructors[T.toString()] = constructor as Constructor<Object>;

}
class ClassBuilder{
  static void registerClasses(){
    register<lists>(() => lists() );
    register<homeEtudient>(() => homeEtudient());
    // register<homeEtudient1>(() => homeEtudient1());
    register<chatHomeScreen>(() => chatHomeScreen());
    register<pr>(() => pr());

  }

  static dynamic fromString(String type){
    if (_constructors[type]!= null) return _constructors[type] ! ();
  }
}