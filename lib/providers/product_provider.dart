import 'dart:convert';

import 'package:fetch_api/models/product_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ProductProvider extends ChangeNotifier {
  // variables

  List<ProductModel> _productList = [];
  bool _isLoading = false;

  // getters

  List<ProductModel> get productList => _productList;
  bool get isLoading => _isLoading;

  Future<void> loadProducts() async {
    _isLoading = true;
    // update listeners (UI)
    notifyListeners();

    try {
      // dont leeave your api url exposed like this in production apps
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> productJson = json.decode(response.body);
        _productList = productJson
            .map((json) => ProductModel.fromJson(json))
            .toList();
      } else {
        if (kDebugMode) {
          print('Failed to load products: ${response.statusCode}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
