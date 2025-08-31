import 'dart:async';

import 'package:appanik/Water%20Tracker/widget/add_water_button.dart';
import 'package:flutter/material.dart';

class WaterTracker extends StatefulWidget {
  const WaterTracker({super.key});

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker> {

  int CurrentInTake = 0;
  final int goal = 5000;
  Timer ? _time;

  @override
  void initState() {
    super.initState();
    _time = Timer.periodic(Duration(seconds: 1), (timer) {
      if (CurrentInTake > 0) {
        setState(() {
          CurrentInTake = (CurrentInTake - 1).clamp(0, goal);
        });
      }
    });
  }


  void waterAdd(int amount) {
    setState(() {
      CurrentInTake = (CurrentInTake + amount).clamp(0, goal);
    });
  }

  void waterReset() {
    setState(() {
      CurrentInTake = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    double Progrees = (CurrentInTake / goal).clamp(0, 1);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Water Tracker",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 7,
                    blurRadius: 7,
                    offset: Offset(0, 3),
                  ),
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  children: [
                    Text(
                      "Today's Water Intake",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "${CurrentInTake} Ltr",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 50,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // circular progress indicator load here
            SizedBox(height: 30),

            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 150,
                  width: 150,
                  child: CircularProgressIndicator(
                    color: Colors.blueAccent,
                    strokeWidth: 30,
                    value: Progrees,
                    backgroundColor: Colors.grey,
                  ),
                ),

                Text(
                  "${(Progrees * 100).toInt()}%",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),

            // <------ Cricular Process End Here !

            //--------> Adding Button here bellow :
            SizedBox(height: 20),

            Container(

              child: Column(
                children: [
                  add_water_button(amount: 100,
                    onClick: () => waterAdd(100),
                    icon: Icons.local_drink,),
                  add_water_button(amount: 500, onClick: () => waterAdd(500),),
                  add_water_button(
                    amount: 1000, onClick: () => waterAdd(1000),),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),

                      onPressed: () => waterReset(),
                      child: Text("RESET", style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),)),
                ],
              ),
            )

            //<-------- Button work End Here.


          ],
        ),
      ),
    );
  }
}