import 'package:favorite_places/widgets/image_input.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favorite_places/providers/user_places.dart';


class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() => _AddPlaceState();
}

class _AddPlaceState extends ConsumerState<AddPlaceScreen> {
  void addItem() {}

  @override
  Widget build(BuildContext context) {
    final _titleContoller = TextEditingController();

    void _savePlace() {
      final enteredTitle = _titleContoller.text;

      if (enteredTitle.isEmpty) {
        return;
      }
      //we add new places and we leave the screen
      ref.read(userPlacesProvider.notifier).addPlace(enteredTitle);
      Navigator.of(context).pop();
    }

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
              decoration: InputDecoration(label: Text('Title')),
              controller: _titleContoller,
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 12,),
            ImageInput(),
            SizedBox(height: 12),
            TextButton.icon(
              onPressed: _savePlace, // <- your function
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
