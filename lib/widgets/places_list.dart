import 'package:favorite_places/screens/places_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/place.dart';

class PlacesList extends StatelessWidget {
  PlacesList({super.key, required this.places});

  final List<Place> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return Center(child: Text('No places added yet', style: TextStyle(color: Colors.white)));
    }
    return ListView.builder(
        itemCount: places.length,
        itemBuilder: (ctx, index) => ListTile(
          title: Text(places[index].title, style: TextStyle(color: Colors.white),
            ),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (ctx) => PlacesDetailsScreen(place: places[index])),
            );
          },
        ),
    );
  }
}
