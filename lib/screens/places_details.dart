import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PlacesDetailsScreen extends StatelessWidget {
  const PlacesDetailsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: Text('Places Details Screen'),
        actions: [],
      ),
      body: Text('Places Details Screen'),
    );
  }
}