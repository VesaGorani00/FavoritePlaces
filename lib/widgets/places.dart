 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:favorite_places/widgets/addPlace.dart';

class Places extends StatefulWidget {
  const Places({super.key});

  @override
  State<Places> createState() {
   return _PlacesState();
  }

}

 class _PlacesState extends State<Places> {
   void addItem() {
     Navigator.of(context).push(
       MaterialPageRoute(builder: (ctx) => AddPlace()),
     );
   }

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(
         title: Text('Your Places'),
         actions: [
           IconButton(
             onPressed: addItem, // call your function here
             icon: Icon(Icons.add),
           ),
         ],
       ),
       body: Center(
         child: Text(
           'No items added yet',
           style: TextStyle(color: Colors.white),
         ),
       ),
     );
   }
 }


