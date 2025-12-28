import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';


class RatingScreen1 extends StatefulWidget {
  final String itemId;
  final String namerating;
    final String uidrating;

  const RatingScreen1({Key? key, 
  required this.itemId,

    required this.uidrating, 
    required this.namerating, 
   }) : super(key: key);

  @override
  _RatingScreen1State createState() => _RatingScreen1State();
}

class _RatingScreen1State extends State<RatingScreen1> {
  double _rating = 0.0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
    title:
     Text('Rate this employer',style: TextStyle(color: Color(0xFF013C42),
      fontSize: 29,
      fontWeight: FontWeight.w600),),
      content: Container(
      
       // width: 250,
      height: 200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RatingBar.builder(
              initialRating: _rating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemSize: 40,
              itemBuilder: (context, _) => Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (value) {
                setState(() {
                  _rating = value;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {

                    // if(  _submitRating == null){
                  const snackBar = SnackBar(
      content: Text("reviews add successfully"),backgroundColor:   Color.fromARGB(255, 206, 181, 247),);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          
                _submitRating();
                
                  Navigator.pop(context);
                //  }
              },
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _submitRating() {
    final ratingsCollection = FirebaseFirestore.instance.collection('ratings');
   
    final ratingData = {
      'itemId': widget.itemId,
      'userId': FirebaseAuth.instance.currentUser!.uid,
      'uidrating':widget.uidrating,
      'value': _rating,
     'namerating':widget.namerating,
      'timestamp': FieldValue.serverTimestamp(),
     
    };
    ratingsCollection.add(ratingData)
      .then((value) => print('Rating submitted'))
      .catchError((error) => print('Error submitting rating: $error'));
  }
}
