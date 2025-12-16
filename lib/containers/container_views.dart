import 'package:flutter/material.dart';
import 'package:task9/numbers/numbers.dart';

class ContainerViews extends StatelessWidget {
  ContainerViews({
    super.key,
    required this.x,
    required this.y,
    required this.plusX,
    required this.minusX,
    required this.plusY,
    required this.minusY,
    required this.customIcon,
    required this.result,
  });
  int x;
  int y;
  VoidCallback plusX;
  VoidCallback plusY;
  VoidCallback minusX;
  VoidCallback minusY;
  num result;
  IconData? customIcon;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 190,
          width: 600,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(35),
          ),
          padding: const EdgeInsets.all(9),
          child: Container(
            height: 80,
            width: 350,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                Container(
                  height: 100,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      x.toString(),
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ),
                ),
                SizedBox(width: 5),
                Icon(customIcon, size: 40, color: Colors.white),
                SizedBox(width: 5),
                Container(
                  height: 100,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      y.toString(),
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ),
                ),
                Icon(Icons.drag_handle_rounded, size: 50, color: Colors.white),
                Container(
                  height: 100,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      result.toString(),
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        NumbersViews(),
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                 border:Border.all(color: Colors.white)
              ),
              child: IconButton(
                onPressed: plusX,
                icon: Icon(Icons.add, color: Colors.green),
              ),
            ),
            SizedBox(width: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                border:Border.all(color: Colors.white)
              ),
              child: IconButton(
                onPressed: minusX,
                icon: Icon(Icons.remove, color: Colors.green),
              ),
            ),
            SizedBox(width: 100),
            Container(
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                 border:Border.all(color: Colors.white)
              ),
              child: IconButton(
                onPressed: plusY,
                icon: Icon(Icons.add, color: Colors.green),
              ),
            ),
            SizedBox(width: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                 border:Border.all(color: Colors.white)
              ),
              child: IconButton(
                onPressed: minusY,
                icon: Icon(Icons.remove, color: Colors.green),
              ),
            ),
            SizedBox(width: 10),
          ],
        ),
      ],
    );
  }
}
