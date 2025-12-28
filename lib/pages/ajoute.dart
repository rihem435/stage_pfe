import 'dart:io';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stagepfe/models/offre.dart';
import 'package:stagepfe/models/offreur.dart';
import 'package:stagepfe/utils/global.dart';

import '../services/service_offreur.dart';
import 'employeur/editoff.dart';
import 'employeur/home_emp.dart';


ServOffreur _servOffreur= ServOffreur();
 final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;

 final _keyForm= GlobalKey<FormState>();
TextEditingController describectr = TextEditingController();
TextEditingController  hoursctr = TextEditingController();
TextEditingController namectr = TextEditingController();
TextEditingController salaryctr = TextEditingController();
TextEditingController  locationctr= TextEditingController();
TextEditingController cityctr = TextEditingController();
TextEditingController _starttime = TextEditingController();
TextEditingController _endtime = TextEditingController();
TextEditingController _date = TextEditingController();

 class OfferForm{
   User user = _firebaseAuth.currentUser!;
   OfferForm(user);
    
    bool    isdescribecorrect = false;
   bool    ishourcorrect = false;
   bool    isnamecorrect = false;
   bool    issalarycorrect = false;
   bool    islocationcorrect = false;
   bool    iscitycorrect = false;

   void showOfferDialog(BuildContext context, ImageSource source)async{
     XFile? _pickerFile= await ImagePicker().pickImage(source: source);
     File _File=File(_pickerFile!.path);
     showDialog(context: context, builder: (BuildContext context) {
      return Scaffold(
         appBar: AppBar(
        title: Text(" Add offer",style: GoogleFonts.ubuntu(color: Colors.white,
        fontSize: 20)),
        centerTitle: true,
        backgroundColor:    Color(0xFFEE9E8E),
       
      ),
        body:
         Container(
           child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                       child: Center(
                           child: Column(children: [
                             SizedBox(height: 20,),
                             SizedBox(
                               height: 115,
                               width: 115,
                             
                               child: Stack(
                                 
                                 fit: StackFit.expand,
                                 clipBehavior: Clip.none,
                                 children: [
                                   CircleAvatar(
                                     backgroundImage: FileImage(_File),
                                     backgroundColor:  Color(0xFFEE9E8E),
                                   ),
                                  
                                 
                                 ],
                               ),
                             ),
                             
                             Form(
                  key:_keyForm,
               child: Column(
                children: [
                  SizedBox(height:30 ,),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 70,
                    child: TextFormField(
                       controller: namectr,
                      
                         validator: (value) {
                          if(value!.isEmpty){
                            return"Name cannot  Be empty";
                          }
                         if(!RegExp( r'^[a-zA-Z\s]+$').hasMatch(value)
                          ) {
                             return"please enter  your Name";
                         
                         }
                                  return null;
                        },
                      style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                    ),
                     decoration: InputDecoration(
                          labelText: "Name",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                            hintText: "Add a title ",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                            prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.title,
                              color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                           
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF190933),
                              width: 3
                              )
                          ),
                          
                           border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                           errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                  ),))
               ),
                SizedBox(height: 20,),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 70,
                    child: TextFormField(
                      controller: describectr,
                     
                         validator: (value) {
                          if(value!.isEmpty){
                            return" cannot  Be empty";
                          }
                         if(!RegExp( r'^[a-z- A-Z\s]+$').hasMatch(value)
                          ) {
                             return"please enter  your describe";
                         
                         }
                                  return null;
                        },
                      style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                    ),
                     decoration: InputDecoration(
                          labelText: "Describe",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                            hintText: "Enter your describe of job",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                            prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.description,
                              color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                           
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF190933),
                              width: 3
                              )
                          ),
                           
                           border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                           errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 7, 107, 221),
                              width: 3
                              )
                          ),
                  ),))
               ),
               SizedBox(height: 20,),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 70,
                    child: TextFormField(
                       controller: hoursctr,
                        
                        validator: (value) {
                          if(value!.isEmpty){
                            return"Hours cannot  Be empty";
                          }
                         if(!RegExp(r'^(?:-?(?:0|[1-9][0-9]*))$').hasMatch(value)
                          ) {
                             return"please enter  your hours";
                         
                         }
                                  return null;
                        },
                      style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                    ),
                     decoration: InputDecoration(
                          labelText: "Hours",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                            hintText: "Enter your working hours",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                            prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.lock_clock,
                              color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                           
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF190933),
                              width: 3
                              )
                          ),
                          
                           border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                           errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 221, 21, 7),
                              width: 3
                              )
                          ),
                  ),))
               ),
            
              
                SizedBox(height: 20,),
               Padding(padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 70,
                    child: TextFormField(
                       controller: salaryctr,
                        
                        validator: (value) {
                          if(value!.isEmpty){
                            return"salary cannot  Be empty";
                          }
                         if(!RegExp(r'^(?:-?(?:0|[1-9][0-9]*))$').hasMatch(value)
                          ) {
                             return"please enter  your salary";
                         
                         }
                                  return null;
                        },
                      style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                    ),
                     decoration: InputDecoration(
                          labelText: "Salary",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                            hintText: "Enter your salary",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                            prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.money_sharp,
                              color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                           
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF190933),
                              width: 3
                              )
                          ),
                          
                           border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                            errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 243, 247, 6),
                              width: 3
                              )
                          ),
                  ),))
               ),
                SizedBox(height:20,),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 70,
                    child: TextFormField(
                       controller: cityctr,
                       
                         validator: (value) {
                          if(value!.isEmpty){
                            return"City cannot  Be empty";
                          }
                         if(!RegExp( r'^[a-z\s]+$').hasMatch(value)
                          ) {
                             return"please enter  your city";
                         
                         }
                                  return null;
                        },
                      style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                    ),
                     decoration: InputDecoration(
                          labelText: "City",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                            hintText: "Add a city ",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                            prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.title,
                              color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                           
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF190933),
                              width: 3
                              )
                          ),
                        
                           border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                           errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(100, 221, 100, 7),
                              width: 3
                              )
                          ),
                  ),))
               ),
               SizedBox(height: 20,),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    height: 70,
                    child: TextFormField(
                       controller: locationctr,
                       
                         validator: (value) {
                          if(value!.isEmpty){
                            return"Location cannot  Be empty";
                          }
                         if(!RegExp( r'^[a-z- A-Z]+$').hasMatch(value)
                          ) {
                             return"please enter  your location";
                         
                         }
                                  return null;
                        },
                      style: GoogleFonts.pacifico(
                          color: Color(0xFFEE9E8E),
                          fontSize: 20,
                    ),
                     decoration: InputDecoration(
                          labelText: "Location",
                          labelStyle: GoogleFonts.ubuntu(
                            color: Color(0xFFEE9E8E),
                            fontSize: 30,
                            fontWeight: FontWeight.w400
                          ),
                            hintText: "Enter your location ",
                          hintStyle: GoogleFonts.ubuntu(
                            color:  Color(0xFFFFDBC3)
                          ),
                            prefixIcon: 
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: SizedBox(width: 70,
                              child: Icon(Icons.business,
                              color:Color(0xFF190933),
                              shadows: [
                                BoxShadow(
                                  color: Colors.pink,
                                  blurRadius: 20,
                                )
                              ],
                              ),
                            ),
                          ),
                           
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF190933),
                              width: 3
                              )
                          ),
                            focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                                color: islocationcorrect ==false?
                              Colors.red :
                               Colors.green,
                              )
                        ),
                           border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 173, 11, 133),
                              width: 3
                              )
                          ),
                           errorBorder:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:Color.fromARGB(255, 221, 21, 7),
                              width: 3
                              )
                          ),
                  ),))
               ),
                                     
                                       SizedBox(height: 20,),
                                      
                             Row(
                 
                              children: [
                                 SizedBox(width: 20,),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Container(
                                    height: 70,
                                    width: 130,
                                    decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0xFFFFDBC3),
                                            offset: Offset(20, 20),
                                            blurRadius: 50,
                                          ),
                                          BoxShadow(
                                              color:  Color(0xFFFFDBC3),
                                              offset: Offset(-20, -20),
                                              blurRadius: 50),
                                        ],
                                        borderRadius: BorderRadius.circular(15),
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFEE9E8E),
                                            Color(0xFF190933),
                                            //Color(0xFFFFDBC3),
                                            // Color(0xFFFFF5E0),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        )),
                                    child: CupertinoButton(
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.edit,
                                              color:Color(0xFFFFF5E0),
                                            ),
                                            Text(
                                              'public',
                                              style: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFF5E0),
                                                  fontSize: 14),
                                            ),
                                          ],
                                        ),
                                        onPressed: () => onsubmit(context, _keyForm, _File, Offreur)
                                         ),
             ),
          ),
          SizedBox(width: 30,),
          Padding( padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Container(
                                    height: 70,
                                    width: 130,
                                    decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0xFFFFDBC3),
                                            offset: Offset(20, 20),
                                            blurRadius: 50,
                                          ),
                                          BoxShadow(
                                              color:  Color(0xFFFFDBC3),
                                              offset: Offset(-20, -20),
                                              blurRadius: 50),
                                        ],
                                        borderRadius: BorderRadius.circular(15),
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFEE9E8E),
                                            Color(0xFF190933),
                                            //Color(0xFFFFDBC3),
                                            // Color(0xFFFFF5E0),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        )),
                                    child: CupertinoButton(
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.edit,
                                              color:Color(0xFFFFF5E0),
                                            ),
                                            Text(
                                              'cancel',
                                              style: GoogleFonts.ubuntu(
                                                  color: Color(0xFFFFF5E0),
                                                  fontSize: 14),
                                            ),
                                          ],
                                        ),
                                        onPressed: () {
                                          Navigator.pop(context);
                                        }
                    )
                    )
                 )])
                   ] ))])))));
                                        });
           

       
     }
     void onsubmit(context, _keyForm, file, User) async{
    if(_keyForm.currentState.validate()){
      Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) =>homeof()));
    const snackBar = SnackBar(
      content: Text("add post with succes"),backgroundColor:   Color(0xFF190933),);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        String _imageURL= await _servOffreur.uploadFile(file);
        Offre offer = Offre(
     name:namectr.text,
     describe:describectr.text,
     salary:salaryctr.text,
   //  hours:hoursctr.text,
     city: cityctr.text,
    // location:locationctr.text,
     //city:global.selectville,
     imageURL:_imageURL,
   //  id:global.uidoffreur,
     nomoffreur: global.nomoffreur,
    uid:_firebaseAuth.currentUser!.uid,
        );
        _servOffreur.createOffer(_firebaseAuth.currentUser!.uid,offer);
    }
   }
   
   }
 