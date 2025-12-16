import 'package:flutter/material.dart';

class NumbersViews extends StatelessWidget {
  const NumbersViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Text("The first number",
      style: TextStyle(fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white),
      ),
      SizedBox(width:40),
      Text("The second number",   
      style: TextStyle(fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white)
      )
      ,],

    );
  }
}
