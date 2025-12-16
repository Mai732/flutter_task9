import 'package:flutter/material.dart';

class ResetButton extends StatefulWidget {
  const ResetButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  State<ResetButton> createState() => _ResetButtonState();
}

class _ResetButtonState extends State<ResetButton> {
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: widget.onPressed,
      child: CircleAvatar(
        radius: 70,
        backgroundColor: Colors.green,
        child: Image.asset(
          'assets/ezgif-5-486e88066809.gif',
          width: 90,
          height: 90,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}