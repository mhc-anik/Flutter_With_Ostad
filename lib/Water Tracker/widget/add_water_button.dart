import 'package:flutter/material.dart';

class add_water_button extends StatelessWidget {
  final int amount;
  IconData? icon;
  final VoidCallback onClick;

  add_water_button({super.key, required this.amount, required this.onClick, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton.icon(
          onPressed: onClick,
          icon: Icon(icon ?? Icons.water_drop),
          label: Text(
            "$amount Ltr",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent[100],
          ),
        ),
      ),
    );
  }
}
