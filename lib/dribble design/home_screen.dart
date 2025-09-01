import 'package:flutter/material.dart';

import 'Utility/FaceDesgin.dart';

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                //Greetting Row Start ---->
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Hi Anik
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hi Anik !",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "01 September 2025 ",
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
        
                    //Notification
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[600],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: EdgeInsets.all(12),
                      child: Icon(
                        Icons.notifications,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
                //Greeting Row End <----
                // Search Box Start --->
                SizedBox(height: 25),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[600],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.white),
                      SizedBox(width: 10),
                      Text("Search", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                SizedBox(height: 25,),
                // Search Box End <-----
                // How do you feel ----->
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "How Do you Feel ?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.more_horiz, color: Colors.white),
                  ],
                ),
                //How do you feel End <----
                // 4 Different Face Start --->
                SizedBox(height: 25,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                  //Bad
                  faceDesign(icon: Icons.sentiment_very_dissatisfied, text: "Bad"),
        
                  //fine
                  faceDesign(icon: Icons.sentiment_dissatisfied, text: "Fine"),
        
                  //well
                  faceDesign(icon: Icons.sentiment_neutral, text: "Well"),
        
                  //Excellent
                  faceDesign(icon: Icons.sentiment_satisfied, text: "Excellent"),
        
        
                ],),
                // 4 Different Face End <---
                SizedBox(height: 25,),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[600],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(100),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

