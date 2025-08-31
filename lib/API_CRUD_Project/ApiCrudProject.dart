import 'dart:convert';
import 'package:appanik/API_CRUD_Project/screen/AddNewProductScreen.dart';
import 'package:appanik/API_CRUD_Project/utility/urls.dart';
import 'package:appanik/API_CRUD_Project/widget/ProductItem.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'models/Products.dart';

class ApiCrudProject extends StatefulWidget {
  const ApiCrudProject({super.key});

  @override
  State<ApiCrudProject> createState() => _ApiCrudProjectState();
}

class _ApiCrudProjectState extends State<ApiCrudProject> {
  /// Making List for temporary store

  List<Products> _productsList = [];

  /// for making refresh button
  bool _getProductInProcess = false;

  /// Life Cycle Method

  @override
  void initState() {
    super.initState();
    _getProductList();
  }

  /// API instigation
  Future<void> _getProductList() async {
    _productsList.clear();
    _getProductInProcess = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.getProductsUrl);
    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);
      for (Map<String, dynamic> product in decodedJson['data']) {
        Products products = Products();
        products.id = product['_id'];
        products.productName = product['ProductName'];
        products.productCode = product['ProductCode'];
        products.img = product['Img'];
        products.qty = product['Qty'];
        products.unitPrice = product['UnitPrice'];
        products.totalPrice = product['TotalPrice'];
        _productsList.add(products);
      }
    }

    _getProductInProcess = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Api Crud Project"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              _productsList.clear();
              _getProductList();
            },
            icon: Icon(Icons.refresh, size: 40),
          ),
        ],
      ),

      body: Visibility(
        visible: _getProductInProcess == false,
        replacement: Center(child: CircularProgressIndicator()),
        child: ListView.builder(
          itemCount: _productsList.length,
          itemBuilder: (context, index) {
            final colors = [
              Colors.blue.shade200,
              Colors.green.shade200,
              Colors.orange.shade200,
              Colors.purple.shade200,
              Colors.red.shade200,
              Colors.teal.shade200,
              Colors.yellow.shade200,
              Colors.pink.shade200,
              Colors.cyan.shade200,
              Colors.indigo.shade200,
            ];
            return
              Card(
              color: colors[index % colors.length],
              child: ProductItem(
                products: _productsList[index],
                refreshProductList: () {
                  _getProductList();
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FilledButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewProductScreen()),
          );
        },
        child: Icon(Icons.add, size: 30),
      ),
    );
  }
}
