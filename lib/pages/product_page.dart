import 'package:fetch_api/providers/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  void initState() {
    // TODO: implement initState
    Future.microtask(
      () => Provider.of<ProductProvider>(context, listen: false).loadProducts(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Product List')),

      body: productProvider.isLoading
          ? CircularProgressIndicator()
          : ListView.separated(
              itemBuilder: (context, index) {
                final product = productProvider.productList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    children: [
                      Image.network(
                        product.image ?? '',
                        height: 100,
                        width: 100,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(product.price.toString()),
                            Text(product.description ?? ''),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (i, o) => Divider(),
              itemCount: productProvider.productList.length,
            ),
    );
  }
}