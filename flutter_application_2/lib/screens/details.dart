import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_2/models/product.dart';

class DetailSCreen extends StatelessWidget {
  const DetailSCreen({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    var products = Provider.of<Products>(context);
    var product = products.items.firstWhere(
      (element) => element.id == productId,
    );

    var nameCtrl = TextEditingController(text: product.name);
    var descCtrl = TextEditingController(text: product.description);
    var priceCtrl = TextEditingController(text: product.price.toString());

    return Consumer<Products>(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextField(controller: nameCtrl),
              SizedBox(height: 15),
              TextField(controller: descCtrl),
              SizedBox(height: 15),
              TextField(controller: priceCtrl),
            ],
          ),
        ),
      ),
      builder: (context, products, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Detail Screen',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            backgroundColor: Colors.lightGreen,
            actions: [
              IconButton(
                onPressed: () => products.toggleFavoriteById(product.id),
                icon: Icon(
                  product.isFav ? Icons.favorite : Icons.favorite_outline,
                  color: Colors.white,
                ),
              ),
            ],
            iconTheme: IconThemeData(color: Colors.white),
          ),
          body: child,
        );
      },
    );
  }
}
