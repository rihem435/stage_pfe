import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
class MessageTextField1 extends StatefulWidget {
  final String currentId1;
  final String friendId1;

  MessageTextField1(this.currentId1,this.friendId1);

  @override
  _MessageTextField1State createState() => _MessageTextField1State();
}

class _MessageTextField1State extends State<MessageTextField1> {
  TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
       color: Colors.white,
       padding: EdgeInsetsDirectional.all(8),
       child: Row(
         children: [
           Expanded(child: TextField(
             controller: _controller,
              decoration: InputDecoration(
                labelText:"Type your Message",
                fillColor: Colors.grey[100],
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 0),
                  gapPadding: 10,
                  borderRadius: BorderRadius.circular(25)
                )
              ),
           )),
           SizedBox(width: 20,),
           GestureDetector(
             onTap: ()async{
               String message = _controller.text;
               _controller.clear();
               await FirebaseFirestore.instance.
               collection('offreur').
               doc(widget.currentId1).
               collection('message1').
               doc(widget.friendId1).
               collection('chats').
               add({
                  "senderId1":widget.currentId1,
                  "receiverId1":widget.friendId1,
                  "message1":message,
                  "type1":"text",
                  "date1":DateTime.now(),
               }).then((value) {
                 FirebaseFirestore.instance
                 .collection('offreur').
                 doc(widget.currentId1).
                 collection('message1').
                 doc(widget.friendId1).set({
                     'last_msg1':message,
                 });
               });

               await FirebaseFirestore.instance
               .collection('student').
               doc(widget.friendId1).
               collection('message').doc(widget.currentId1).collection("chats").add({
                 "senderId":widget.currentId1,
                 "receiverId":widget.friendId1,
                 "message":message,
                 "type":"text",
                 "date":DateTime.now(),

               }).then((value){
                 FirebaseFirestore.instance.
                 collection('student')
                 .doc(widget.friendId1)
                 .collection('message')
                 .doc(widget.currentId1)
                 .set({
                   "last_msg":message
                 });
               });
             },
             child: Container(
               padding: EdgeInsets.all(8),
               decoration: BoxDecoration(
                 shape: BoxShape.circle,
                 color: Color(0xFFEE9E8E),
               ),
               child: Icon(Icons.send,color: Colors.white,),
             ),
           )
         ],
       ),
      
    );
  }
}