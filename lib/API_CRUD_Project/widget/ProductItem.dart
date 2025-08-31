import 'package:appanik/API_CRUD_Project/models/Products.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import '../screen/UpdateProductScreen.dart';
import '../utility/urls.dart';

class ProductItem extends StatefulWidget {
  const ProductItem({
    super.key, required this.products, required this.refreshProductList,
  });

  final Products products;
  final VoidCallback refreshProductList;

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  bool _deleteProductInProcess = false;


  @override
  Widget build(BuildContext context) {
    return
      ListTile(
      leading: CircleAvatar(
        radius: 40,
        child: Image.network(
            widget.products.img,
          errorBuilder: (_,__,___,){
              return Icon(Icons.image_search_rounded,size: 40,);
        },
        ),

      ),
      title: Text(
        widget.products.productName,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Product Quantity : ${widget.products.qty} Pcs"),
          Text("Product Price : ${widget.products.unitPrice} Tk"),
          Text("Total Price : ${widget.products.totalPrice} Tk"),
          Text("Url : ${widget.products.img}"),
        ],
      ),
      trailing: Visibility(
        visible: _deleteProductInProcess == false,
        replacement: CircularProgressIndicator(),
        child: PopupMenuButton<ProductOptions>(
          itemBuilder:(context){
            return [


              PopupMenuItem(
                value: ProductOptions.Update,
                child: Row(
                  children: [
                    Icon(Icons.edit, color: Colors.blueAccent),
                    SizedBox(width: 10,),
                    Text("Update",style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),),
                  ],
                ),
              ),

              PopupMenuItem(
                value: ProductOptions.Delete,
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 10,),
                    Text("Delete",style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),),
                  ],
                ),
              ),

            ];
          },
          onSelected: (ProductOptions SelectedOption){
            if(SelectedOption == ProductOptions.Delete){
              _deleteProduct();
            } else if(SelectedOption == ProductOptions.Update){
              Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProductScreen(
                products: widget.products,
              )));
            }
          },
        ),
      ),
    );
  }

  // Working for delete Button
  Future<void> _deleteProduct() async {

    _deleteProductInProcess = true;
    setState(() { });


    Uri uri = Uri.parse(Urls.deleteProductsUrl(widget.products.id));
    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      widget.refreshProductList();

    }
    _deleteProductInProcess = false;
    setState(() { });
  }
}

enum ProductOptions {
  Update,
  Delete
}
