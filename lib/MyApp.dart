import 'package:appanik/API_CRUD_Project/ApiCrudProject.dart';
import 'package:appanik/Exam_Week_03/ExamWeek03.dart';
import 'package:flutter/material.dart';

import 'dribble design/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        colorSchemeSeed: Colors.blue,
      ),

      //home: ApiCrudProject(),
      //home: homeScreen(),
      //home: Examweek03(),

    );
  }
}
