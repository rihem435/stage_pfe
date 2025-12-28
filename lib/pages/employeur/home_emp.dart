import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:stagepfe/pages/employeur/exemple.dart';
import 'package:stagepfe/pages/employeur/login_offreur.dart';
import 'package:stagepfe/pages/img.dart';
import 'package:stagepfe/utils/global.dart';
import '../../services/service_offreur.dart';
import 'addoffer.dart';
import 'deleteoffre.dart';



final _regisKey1 = GlobalKey<FormState>();
TextEditingController _nameCtrl = TextEditingController();
TextEditingController _starttime = TextEditingController();
TextEditingController _endtime = TextEditingController();
TextEditingController _date = TextEditingController();
TextEditingController _passwordCtrl = TextEditingController();

ServOffreur _ServOffreur = ServOffreur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
class homeof extends KFDrawerContent {

User user = _firebaseAuth.currentUser!;
  @override
  State<homeof> createState() => _homeofState();
}

class _homeofState extends State<homeof> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Color.fromARGB(255, 255, 255, 255),
        appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFEE9E8E),
        shadowColor: Color(0xFFFFDBC3),
        title: Row(
          children: [
            IconButton(onPressed: widget.onMenuPressed, icon: Icon(Icons.menu)),
            Padding(
              padding: const EdgeInsets.all(80),
              child: Text('Home',style: GoogleFonts.ubuntu(
                                                  color: Colors.white,
                                                  fontSize: 30),),
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => loginof()),
                    (route) => false);
              },
              icon: Icon(Icons.logout))
        ],
      ),
      body:  StreamBuilder(
        stream: FirebaseFirestore.instance
        .collection("offreur")
       .doc(widget.user.uid)
      //  .where('uid', isEqualTo: widget.user.uid)
        .snapshots(),
        builder: (context,AsyncSnapshot snapshot) {
        if(snapshot.hasData){
        return Stack(
        children: [
            Positioned(
                left: 340,
                

                 child: Container(
                             child: IconButton(
                  icon: Icon(
                    Icons.add_circle,
                    color: Color(0xFFFFDBC3),

                    size:50,
                  ),
                  onPressed: () {
                   global.nomoffreur= snapshot.data!['uid'];
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => addOf()));
                  },
                             ),
                           ),
               ) , 
                
          
            Positioned(
              left: 20,
              top: 50,
              child: Container(
                  height:700,
                width: 340,
                 decoration: BoxDecoration(
                  color: Color.fromARGB(255, 245, 251, 255),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  )
                ),
              child: Column(
                children: [
                
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 15, right: 15, top: 20),
                                  child: FutureBuilder<QuerySnapshot>(
                                  future:_ServOffreur.fetchoffre(
                                  global.uid="${widget.user.uid}"
                                  ),
                                  builder: (context, snapshot) {
                                    if (snapshot.hasData) {
                                      return 
                                  ListView.builder(
                                        itemCount:snapshot.data!.docs.length ,
                                         scrollDirection: Axis.vertical,
                                         itemBuilder: (BuildContext context, index) {

                                            return GestureDetector(
                                             
                                            child:
                                            Container(
                                              decoration: BoxDecoration(   
                                                 gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                            //            Color.fromARGB(255, 171, 221, 255),
                            //  Color.fromARGB(255, 191, 181, 255),
                             Color(0xFFEE9E8E),
                             Color(0xFF190933),
          
                                      ]
                                    ),
                                                borderRadius: BorderRadius.circular(16)
                                              ),
                                              
                                           height:160,
                                           width: 130,
                                           margin: EdgeInsets.all(10),
                                          
                                           child:Row(
                                            children: [
                                              
                                              SizedBox(width: 15,),
                                              Container(
                                                 
                                                 height:160,
                                                 width: 210,
                                                 decoration: BoxDecoration(
                                                  
                                                   borderRadius: BorderRadius.circular(16)
                                                 ),
                                                 child: Column(
                                                  children: [
                                                    SizedBox(height: 19,),
                                                     Row(
                                                      children: [
                                                        Container(
                                                          width: 50,
                                                          height: 50,
                                                          child: Image.network
                                                          (snapshot.data!.docs[index]['imageURL'],)
                                                        ),
                                                        SizedBox(width: 35,),
                                                         Text("Name:", 
                                                         style: GoogleFonts.ubuntu(
                                                          color: Colors.white,
                                                          fontSize: 18,
                                                          fontWeight: FontWeight.w500
                                                         ),),
                                                          SizedBox(width: 2,),
                                                          Text(snapshot.data!.docs[index]['name'],
                                                           style: GoogleFonts.ubuntu(
                                                          color: Colors.white,
                                                          fontSize: 18,
                                                          fontWeight: FontWeight.w500
                                                         ),),
                                                         
                                                      ],
                                                     ),
                                                      SizedBox(height: 8,),
                                                     Row(
                                                      children: [
                                                        SizedBox(width: 20,),
                                                        Icon(Icons.hourglass_top),
                                                          Text(snapshot.data!.docs[index]['starttime'],
                                                           style: GoogleFonts.ubuntu(
                                                          color: Colors.white,
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700
                                                         ),),
                                                     SizedBox(width: 20,),
                                                      Icon(Icons.hourglass_bottom),
                                                          Text(snapshot.data!.docs[index]['endtime'],
                                                           style: GoogleFonts.ubuntu(
                                                          color: Colors.white,
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700
                                                         ),),
                                                      ],
                                                     ),
                                                     SizedBox(height: 8,),
                                                     Row(
                                                      children: [
                                                        SizedBox(width: 70,),
                                                          Text(snapshot.data!.docs[index]['date'],
                                                           style: GoogleFonts.ubuntu(
                                                          color: Colors.white,
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700
                                                         ),),
                                                     
                                                      ],
                                                     ),
                                                      
                                                    
                                                     Row(
                                                      children: [
                                                        SizedBox(width: 70,),
                              IconButton(onPressed: () {
                              _nameCtrl.text =snapshot.data!.docs[index]['name'];
                              _date.text = snapshot.data!.docs[index]['date'];
                             _starttime.text = snapshot.data!.docs[index]['starttime'];
                              _endtime.text = snapshot.data!.docs[index]['endtime']; 
                             showDialog(context: context, builder: (context) => AlertDialog(
      
      title: Text("Modify offer",style: TextStyle(color: Color(0xFF013C42),
      fontSize: 29,
      fontWeight: FontWeight.w600),),
      content: 
      Container(
        child:SingleChildScrollView(
          child:
      Form(
        key: _regisKey1,
        child: Column(
           children: [
             
              TextFormField(
               controller: _nameCtrl,
             decoration: InputDecoration(
                  hintText: "Name",
                  labelText: "Name",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(11))),
                   validator: (value){
             if (value!.isEmpty) {
                                return 'Name cannot be empty';
                              }
                              if (!RegExp(
                                      r'^[a-z- A-Z]+$')
                                  .hasMatch(value)) {
                                return 'Please enter correct name';
                              }else
                              return null;
                            },
             ),
            
             
                                TextFormField(
                                  controller: _date,
                                  decoration: InputDecoration(
                                    labelText: "Date",
                                    hintText: "Enter the date here",
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(11))),
                                  
                                  onTap: () async {
                                    DateTime? pickeddate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2100));
                                    if (pickeddate != null) {
                                      setState(() {
                                        _date.text = DateFormat('dd-MM-yyyy')
                                            .format(pickeddate);
                                     });
                                    }
                                  },
                                  ),
                                   SizedBox(height: 10,),
                                        TextFormField(
                                      controller: _starttime,
                                      decoration: InputDecoration(
                                        labelText: "Start Time",
                                        hintText: "00:00",
                                        suffixIcon: Icon(
                                            Icons.access_time,
                                          ),
                                           border: OutlineInputBorder(borderRadius: BorderRadius.circular(11))
                                      ),
                                      onTap: () async {
                                        final TimeOfDay? picked =
                                            await showTimePicker(
                                                initialEntryMode:
                                                    TimePickerEntryMode.input,
                                                context: context,
                                                initialTime: TimeOfDay.now());
                                        if (picked != null) {
                                          setState(() {
                                            _starttime.text =
                                                picked.format(context);
                                          });
                                        }
                                      },
                                     
                                    ),
             SizedBox(height: 10,),
                TextFormField(
                                      controller: _endtime,
                                      decoration: InputDecoration(
                                        labelText: "End Time",
                                       
                                        hintText: "00:00",
                                       
                                        suffixIcon: Icon(Icons.access_time,
                                          ),
                                           border: OutlineInputBorder(borderRadius: BorderRadius.circular(11))
                                      ),
                                      onTap: () async {
                                        final TimeOfDay? pickedend =
                                            await showTimePicker(
                                                initialEntryMode:
                                                    TimePickerEntryMode.input,
                                                context: context,
                                                initialTime: TimeOfDay.now());
                                        if (pickedend != null) {
                                          setState(() {
                                            _endtime.text =
                                                pickedend.format(context);
                                          });
                                        }
                                      },
                                     
                                    )
                                  
                                                       

                                                      ])
      )
        )
      ),
                              
            
              
        actions: [
          Center(
            child: Column(
              children:[
            CupertinoButton(
               
                color: Color.fromARGB(255, 223, 233, 234),



              child: const Text('Cancel',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
               onPressed: () async{
             Navigator.pop(context);
             
  }),
  SizedBox(height: 10,),

            CupertinoButton(
               
               color: Color.fromARGB(255, 54, 215, 70),
                      
              child: const Text('Edit',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),), onPressed: () async{
              snapshot.data!.docs[index].reference.update({
                "name":_nameCtrl.text,
                "date":_date.text,
                "starttime":_starttime.text,
                 "endtime":_endtime.text,
                //"salary":_salaryCtrl.text,
              }).whenComplete(() => Navigator.pop(context));
  }
  ),]
            ),
          )
   
        ],
    
    ));
                                 
                           }, icon: Icon( Icons.edit,color:Color.fromARGB(255, 54, 215, 70), size: 32 )),
                                                        
                                                          IconButton(icon: Icon( Icons.delete,color:Colors.red, size: 32 ),
                                                          onPressed: () async{
                                                         showDialog(context: context, builder: (context) =>  deletRendezVous(adTutor:snapshot.data!.docs[index].id)); 
                                                          },)
                                                      ]
                                                     ),
                                                  ]
                                                 ),
                                              )
                                            ]
                                           ),
                                                    
                                             ) );
                                            
                                         }
                                    );
   } else {
                        return  Center(
                                    child: SizedBox(
                                      height: 43,
                                      width: 43,
                                      
                                    ),
                        );
                      }

  }),
                                  ),
                                ),
                              ],
                            ),
                          ),
            ),
               
              
            
        ],
      );
         }else{
          return Container(
            color: Colors.white,
          );
        }
        }
        
      ),
       
         
    );
  }
}
 