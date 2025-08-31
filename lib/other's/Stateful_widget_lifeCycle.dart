

import 'package:flutter/material.dart';

class StatefulWidgetLifecycle extends StatefulWidget {
   const StatefulWidgetLifecycle({super.key});

  @override
  State<StatefulWidgetLifecycle> createState() => _StatefulWidgetLifecycleState();
}

class _StatefulWidgetLifecycleState extends State<StatefulWidgetLifecycle> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Column(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Text("$count",style: TextStyle(fontSize: 70,fontWeight: FontWeight.bold),),
         SizedBox(height: 40,),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceAround,
           children: [

             TextButton(onPressed: (){
               count ++;
               print(count);
               setState(() {});

             },
                 style: TextButton.styleFrom(
                   foregroundColor: Colors.white,
                   backgroundColor: Colors.green,
                 ), child: Text("Increment",style: TextStyle(
               fontSize: 30,
               fontWeight: FontWeight.bold,
             ),)),
             TextButton(onPressed: (){
               count --;
               print(count);
               setState(() {});
             },
                 style: TextButton.styleFrom(
                   foregroundColor: Colors.white,
                   backgroundColor: Colors.red,
                 ), child: Text("Decrement",style: TextStyle(
                   fontSize: 30,
                   fontWeight: FontWeight.bold,
                 ),)),
           ],
         ),

       ],
     ),
   );
  }
}


