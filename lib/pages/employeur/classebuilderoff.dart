
import 'package:stagepfe/pages/employeur/Home_off.dart';
import 'package:stagepfe/pages/employeur/addoffer.dart';
import 'package:stagepfe/pages/employeur/historique.dart';
import 'package:stagepfe/pages/employeur/profilof.dart';
import 'package:stagepfe/pages/employeur/test.dart';
import 'package:stagepfe/pages/ff.dart';
import 'package:stagepfe/pages/home.dart';
import 'package:stagepfe/pages/homee.dart';
import 'package:stagepfe/pages/list.dart';
import 'package:stagepfe/pages/liste3.dart';
import 'package:stagepfe/pages/etudiant/Home_student.dart';
import 'package:stagepfe/pages/etudiant/login_etudiant.dart';
import 'package:stagepfe/pages/etudiant/editprofile_etudiant.dart';
import 'package:stagepfe/pages/etudiant/profile.dart';

import 'home_emp.dart';
import 'listEtudient.dart';
import 'message/chathome1.dart';
import 'profilof.dart';

typedef T Constructor<T>();
final Map<String, Constructor<Object>> _constructors = <String, Constructor<Object>>{};
void register<T>(Constructor<T> constructor){
  _constructors[T.toString()] = constructor as Constructor<Object>;

}
class ClassBuilder2{
  static void registerClasses(){
    register<homE> (() => homE());
    register<homeclient>(() => homeclient());
     register<chatHomeScreen1>(() => chatHomeScreen1());
    register<profilof>(() => profilof());

    
  }

  static dynamic fromString(String type){
    if (_constructors[type]!= null) return _constructors[type] ! ();
  }
}

 
