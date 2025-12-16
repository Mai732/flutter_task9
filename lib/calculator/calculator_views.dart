import 'dart:math';
import 'package:flutter/material.dart';
import 'package:task9/containers/container_views.dart';
import 'package:task9/buttons/buttons_view.dart';
import 'package:task9/buttons/reset.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class CalculatorViews extends StatefulWidget {
  const CalculatorViews({super.key});

  @override
  State<CalculatorViews> createState() => _CalculatorViewsState();
}

class _CalculatorViewsState extends State<CalculatorViews> {
  int x = 0;
  int y = 0;
  num result = 0;
  IconData? customIcon;
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.black),
        backgroundColor: Colors.black38,
        body: Column(
          children: [
            ContainerViews(
              x: x,
              y: y,
              plusX: () {
                setState(() {
                  x++;
                });
              },
              minusX: () {
                setState(() {
                  x--;
                });
              },
              plusY: () {
                setState(() {
                  y++;
                });
              },
              minusY: () {
                setState(() {
                  y--;
                });
              },
              result: result,
              customIcon: customIcon,
            ),
            SizedBox(height: 10),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ButtonsView(
                  title: "Addition",
                  icon: Icons.add,
                  function: () {
                    setState(() {
                      customIcon = Icons.add;
                      result = x + y;
                    });
                  },
                ),
                ButtonsView(
                  title: "Subtraction",
                  icon: Icons.remove,
                  function: () {
                    setState(() {
                      customIcon = Icons.remove;
                      result = x - y;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ButtonsView(
                  title: "Multiplication",
                  icon: Icons.add,
                  function: () {
                    setState(() {
                      customIcon = Icons.close;
                      result = x * y;
                    });
                  },
                ),
                ButtonsView(
                  title: "Division",
                  icon: MdiIcons.division,  
                  function: () {
                    setState(() {
                      customIcon =  MdiIcons.division;
                      result = x / y;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ButtonsView(
                  title: "Exponention",
                  icon: Icons.keyboard_arrow_up_outlined,
                  function: () {
                    setState(() {
                      customIcon = Icons.keyboard_arrow_up_outlined;
                      result = pow(x, y);
                    });
                  },
                ),
                ButtonsView(
                  title: "Modulus",
                  icon: Icons.percent,
                  function: () {
                    setState(() {
                      customIcon = Icons.percent;
                      result = x % y; 
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 40),
            ResetButton(
              onPressed: () {
                setState(() {
                  x = 0;
                  y = 0;
                  result = 0;
                  customIcon = null;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}