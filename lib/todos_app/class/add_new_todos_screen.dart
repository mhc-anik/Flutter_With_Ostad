import 'package:appanik/todos_app/class/class_todos.dart';
import 'package:flutter/material.dart';

class AddNewTodosScreen extends StatefulWidget {
  const AddNewTodosScreen({super.key});

  @override
  State<AddNewTodosScreen> createState() => _AddNewTodosScreenState();
}

class _AddNewTodosScreenState extends State<AddNewTodosScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Todos"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleTEController,
                decoration: InputDecoration(
                  labelText: "Title",
                  hintText: "Enter Title",
                  border: OutlineInputBorder(),
                ),
                validator: (String ? value){
                  if(value!.isEmpty){
                    return "Please Enter Title";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _descriptionTEController,
                decoration: InputDecoration(
                  labelText: "Description",
                  hintText: "Enter Description",
                  border: OutlineInputBorder(),
                ),
                validator: (String ? value){
                  if(value!.isEmpty){
                    return "Please Enter Description";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  if(!_formKey.currentState!.validate()){
                    return;
                  }
                  Todos todos = Todos(
                    title: _titleTEController.text.trim(),
                    description: _descriptionTEController.text.trim(),
                    status: "Pending",
                    createDate: DateTime.now(),
                  );
                  Navigator.pop(context, todos);
                },
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
