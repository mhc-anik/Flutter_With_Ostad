//create a app for manage to dos
// Todos -- Requirements
// ID, Titile, Descriptions, Status(Pending, InProcess, Done), createAd
// List will store this todos
// New Screen for making todos

import 'package:appanik/todos_app/class/class_todos.dart';
import 'package:flutter/material.dart';

import 'class/add_new_todos_screen.dart';

class TodosApp extends StatefulWidget {
  const TodosApp({super.key});

  @override
  State<TodosApp> createState() => _TodosAppState();
}

class _TodosAppState extends State<TodosApp> {
  List<Todos> todosList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          "Todos App",
          style: TextStyle(
            fontFamily: "Pacifico",
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: todosList.length,
        itemBuilder: (context, index) {
          // here todos use kore object create korlam
          Todos todos = todosList[index];

          return Card(
            color: Colors.orange[100],
            child: ListTile(
              onLongPress: (){
                setState(() {
                  todosList.removeAt(index);
                });
              },
              title: Text(
                todos.title, // class theka tile use korlam
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.blueAccent,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(todos.description), // class theka description use korlam
                  Text("Created Date : ${todos.createDate}"),
                ],
              ),
              trailing: Container(
                alignment: Alignment.center,
                width: 80,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  todos.status,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          /*Todos todos = Todos(
            id: 1,
            title: "Anik",
            description: "Flutter Description",
            status: "Pending",
            createDate: DateTime.now(),
          );
          todosList.add(todos);
          setState(() {});*/

          Todos? todos = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewTodosScreen()),
          );
          if (todos != null) {
            todosList.add(todos);
            setState(() {});
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
