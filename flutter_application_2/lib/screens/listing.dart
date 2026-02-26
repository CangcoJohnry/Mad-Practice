import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/product.dart';
import 'package:flutter_application_2/screens/details.dart';
import 'package:provider/provider.dart';

import '../models/cart.dart';

class ProductListing extends StatelessWidget {
  ProductListing({super.key});

  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  // final products = Products();

  @override
  Widget build(BuildContext context) {
    // var productList = products.items;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'MAD Shopping',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: Colors.lightGreen,
        actions: [
          Consumer<Cart>(
            builder: (context, cart, child) => Stack(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.shopping_cart_checkout_rounded,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: Container(
                    color: Colors.red,
                    child: Text(
                      cart.totalQuantity > 99
                          ? '99+'
                          : cart.totalQuantity.toString(),
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => showAddDialog(context),
            icon: Icon(
              Icons.add,
              size: 25,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: .all(12),
        child: Consumer<Products>(
          builder: (context, products, _) => ListView.builder(
            itemBuilder: (_, i) {
              var prod = products.items[i];
              return Card(
                child: ListTile(
                  onTap: () => goToDetails(context, prod.id),
                  title: Text(prod.name),
                  trailing: Row(
                    mainAxisSize: .min,
                    children: [
                      IconButton(
                        onPressed: () => changeFavorite(context, prod.id),
                        icon: Icon(
                          products.items[i].isFav
                              ? Icons.favorite
                              : Icons.favorite_outline,
                          color: prod.isFav ? Colors.redAccent : Colors.black,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          addToCart(context, prod);
                        },
                        icon: Icon(
                          Icons.shopping_cart_outlined,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            itemCount: products.items.length,
          ),
        ),
      ),
    );
  }

  void showAddDialog(BuildContext ctx) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        title: Text('Add Product'),
        content: Column(
          mainAxisSize: .min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                label: Text('Name'),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 6,
            ),
            TextField(
              controller: descCtrl,
              decoration: InputDecoration(
                label: Text('Description'),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 6,
            ),
            TextField(
              controller: priceCtrl,
              decoration: InputDecoration(
                label: Text('Price'),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(onPressed: () => addProduct(ctx), child: Text('ADD')),
        ],
      ),
    );
  }

  void addProduct(BuildContext ctx) {
    var p = Product(
      id: 10,
      name: nameCtrl.text,
      description: descCtrl.text,
      price: double.parse(priceCtrl.text),
    );
    var products = Provider.of<Products>(ctx, listen: false);
    products.add(p);
    Navigator.of(ctx).pop();
  }

  void changeFavorite(BuildContext ctx, int id) {
    var products = Provider.of<Products>(ctx, listen: false);
    products.toggleFavoriteById(id);
  }

  void goToDetails(BuildContext ctx, int id) {
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (_) => DetailSCreen(productId: id),
      ),
    );
  }

  void addToCart(BuildContext ctx, Product p) {
    var cartProvider = Provider.of<Cart>(ctx, listen: false);

    var cartItem = CartItem(product: p);
    cartProvider.add(cartItem);
  }
}
