import 'dart:convert';
import 'package:appanik/API_CRUD_Project/models/Products.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key, required this.products});

  final Products products;

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  bool _updateProductInProcess = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _NameController = TextEditingController();
  final TextEditingController _CodeController = TextEditingController();
  final TextEditingController _QuantityController = TextEditingController();
  final TextEditingController _PriceController = TextEditingController();
  final TextEditingController _ImageUrlController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _NameController.text = widget.products.productName;
    _CodeController.text = widget.products.productCode.toString();
    _QuantityController.text = widget.products.qty.toString();
    _PriceController.text = widget.products.unitPrice.toString();
    _ImageUrlController.text = widget.products.img;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Product"),
      ),

      body:
      Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
                          visible: _updateProductInProcess == false,
                          replacement: Center(child: CircularProgressIndicator()),
                          child: FilledButton(onPressed: _updateProduct, child: Text("Update Product"))),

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

  Future<void>_updateProduct() async {
    if(_formKey.currentState!.validate() == false){
      return;
    }
    _updateProductInProcess = true;
    setState(() {});

    Uri uri = Uri.parse("http://35.73.30.144:2008/api/v1/UpdateProduct/${widget.products.id}");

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

    //--------------
    http.Response response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(requestBody),
    );

    _updateProductInProcess = false;
    setState(() {});

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Product updated successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Update failed: ${response.statusCode}")),
      );
    }

    //-------------



  }


  @override
  dispose(){
    _NameController.dispose();
    _CodeController.dispose();
    _QuantityController.dispose();
    _PriceController.dispose();
    _ImageUrlController.dispose();
    super.dispose();
  }
}

