import 'package:favorite_places/widgets/places_list.dart';
import 'package:flutter/material.dart';
import 'package:favorite_places/screens//add_Place.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  State<PlacesScreen> createState() {
   return _PlacesState();
  }
}

 class _PlacesState extends State<PlacesScreen> {


   @override
   Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(
         title: Text('Your Places'),
         actions: [
           IconButton(
             onPressed: () {
               Navigator.of(context).push(
                 MaterialPageRoute(builder: (ctx) => AddPlaceScreen()),
               );
             }, // call your function here
             icon: Icon(Icons.add),
           ),
         ],
       ),
       body: PlacesList(places: [])
     );
   }
 }


