
import 'package:everything_for_sale_app/model/CarModel.dart';
import 'package:everything_for_sale_app/pages/checkout.dart';
import 'package:everything_for_sale_app/provider/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';




class ProductsAndPrice extends StatelessWidget {
  const ProductsAndPrice({super.key});

  @override
  Widget build(BuildContext context) {
     final Carttt = Provider.of<Cart>(context);
    return Row(
      children: [
        Stack(
          children: [
            Positioned(
              bottom: 22,
              child: Container(
                // ignore: sort_child_properties_last
                child: Text(
                  "${Carttt.selectedproducts.length}",
                  style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                ),
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color.fromARGB(210, 181, 225, 252),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            IconButton(
              onPressed: () {
                  Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => Checkout(),
                  ),
                );
              },
              icon: Icon(Icons.add_shopping_cart, color: Colors.white),
            ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Text(
            "\$ ${Carttt.price}",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    );
    ();
  }
}
