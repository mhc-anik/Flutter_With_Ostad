import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../widget/SnackBarMessage.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  bool _addProduceInProcess = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _NameController = TextEditingController();
  final TextEditingController _CodeController = TextEditingController();
  final TextEditingController _QuantityController = TextEditingController();
  final TextEditingController _PriceController = TextEditingController();
  final TextEditingController _ImageUrlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add New Product")),

      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    spacing: 20,
                    children: [


                      TextFormField(
                        controller: _NameController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.label),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "Product Name",
                          labelText: "Product Name",
                        ),
                        validator: (String? value) {
                          if (value?.trim().isEmpty ?? true) {
                            return 'Enter your value';
                          }
                          return null;
                        },
                      ),

                      TextFormField(
                        controller: _CodeController,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.label),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "Product Code",
                          labelText: "Product Code",
                        ),
                        validator: (String? value) {
                          if (value?.trim().isEmpty ?? true) {
                            return 'Enter your value';
                          }
                          return null;
                        },
                      ),

                      TextFormField(
                        controller: _QuantityController,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.label),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "Product Quantity",
                          labelText: "Product Quantity",
                        ),
                        validator: (String? value) {
                          if (value?.trim().isEmpty ?? true) {
                            return 'Enter your value';
                          }
                          return null;
                        },
                      ),

                      TextFormField(
                        controller: _PriceController,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.label),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "Product Price",
                          labelText: "Product Price",
                        ),
                        validator: (String? value) {
                          if (value?.trim().isEmpty ?? true) {
                            return 'Enter your value';
                          }
                          return null;
                        },
                      ),

                      TextFormField(
                        controller: _ImageUrlController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.label),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "Input Image Url",
                          labelText: "Input Image Url",
                        ),
                        validator: (String? value) {
                          if (value?.trim().isEmpty ?? true) {
                            return 'Enter your value';
                          }
                          return null;
                        },
                      ),

                      Visibility(
                        visible: _addProduceInProcess == false,
                        replacement: Center(
                          child: CircularProgressIndicator(),
                        ),
                        child: FilledButton(
                          onPressed: _onTabProductAdd,
                          child: Text("Add New Product"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTabProductAdd() async {

    if (_formKey.currentState!.validate() == false) {
      return;
    }

    _addProduceInProcess = true;
    setState(() {});

    // Prepair Url to Request
    Uri uri = Uri.parse("http://35.73.30.144:2008/api/v1/CreateProduct");

    // Prepair Data

    int totalPrice =
        int.parse(_PriceController.text) * int.parse(_QuantityController.text);
    Map<String, dynamic> requestBody = {
      "ProductName": _NameController.text,
      "ProductCode": int.parse(_CodeController.text),
      "Img": _ImageUrlController.text,
      "Qty": int.parse(_QuantityController.text),
      "UnitPrice": int.parse(_PriceController.text),
      "TotalPrice": totalPrice,
    };

    // Request With Data

    http.Response response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode(requestBody),
    );
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);
      if (decodedJson['status'] == 'success') {
        _clearText();
        showSnackBarMessage(context, "Product Added Successfully");
      } else {
        String errorMessage = decodedJson['data'];
        showSnackBarMessage(context, "Something Went Wrong");
      }

    }


    _addProduceInProcess = false;
    setState(() {});
  }

  void _clearText() {
    _NameController.clear();
    _CodeController.clear();
    _QuantityController.clear();
    _PriceController.clear();
    _ImageUrlController.clear();
  }



  @override
  dispose() {
    _NameController.dispose();
    _CodeController.dispose();
    _QuantityController.dispose();
    _PriceController.dispose();
    _ImageUrlController.dispose();
    super.dispose();
  }
}
