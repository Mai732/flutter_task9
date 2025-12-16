import 'package:flutter/material.dart';

class ButtonsView extends StatelessWidget {
  ButtonsView({super.key, required this.function,required this.title, required this.icon});

  String title;
  IconData icon;
  VoidCallback function;
 

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: function,
      icon: Icon(icon, size: 20),
      label: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        minimumSize: const Size(140, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
    );
    
  }

  Widget elevatedButton(String title, IconData icon, VoidCallback function) {
    return ElevatedButton.icon(
      onPressed: function,
      icon: Icon(icon, size: 20),
      label: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        minimumSize: const Size(140, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
    );
  }
}
