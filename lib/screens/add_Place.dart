import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddPlaceScreen extends StatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  State<AddPlaceScreen> createState() => _AddPlaceState();
}

class _AddPlaceState extends State<AddPlaceScreen> {
  void addItem() {}

  @override
  Widget build(BuildContext context) {
    final _titleContoller = TextEditingController();

    @override
    void dispose() {
      _titleContoller.dispose();
      super.dispose();
    }

    return Scaffold(
      appBar: AppBar(title: Text('Add new Place')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(label: Text('Title'),),
              controller: _titleContoller,
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 12),
            TextButton.icon(
              onPressed: addItem, // <- your function
              icon: Icon(Icons.add, color: Colors.white),
              label: Text('Add Place', style: TextStyle(color: Colors.white)),
              style: TextButton.styleFrom(
                backgroundColor: Colors.black54,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
