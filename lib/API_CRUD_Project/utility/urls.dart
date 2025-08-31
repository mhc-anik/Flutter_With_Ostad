class Urls {
  static const String _baseUrl = 'http://35.73.30.144:2008/api/v1';
  static const String getProductsUrl = '$_baseUrl/ReadProduct';
  static const String postProductsUrl = '$_baseUrl/CreateProduct';
  static String deleteProductsUrl(String id) => '$_baseUrl/DeleteProduct/$id';
}