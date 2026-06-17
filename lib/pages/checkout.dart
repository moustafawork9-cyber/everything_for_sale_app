import 'package:everything_for_sale_app/provider/cart.dart';
import 'package:everything_for_sale_app/shared/appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    final carttt = Provider.of<Cart>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 25, 45, 111),
        title: Text("Checkout Screen", style: TextStyle(color: Colors.white)),

        iconTheme: const IconThemeData(color: Colors.white),

        actions: [ProductsAndPrice()],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            child: SizedBox(
              height: 550,
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: carttt.selectedproducts.length,

                itemBuilder: (BuildContext context, int index) {
                  return Card(
                    child: ListTile(
                      title: Text(
                        carttt.selectedproducts[index].name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "\$ ${carttt.selectedproducts[index].price} - ${carttt.selectedproducts[index].location}",
                        style: TextStyle(fontSize: 14),
                      ),
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(
                          carttt.selectedproducts[index].imagePath,
                        ),
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          carttt.delete(carttt.selectedproducts[index]);
                        },
                        icon: Icon(Icons.remove),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ButtonStyle(
              // ignore: deprecated_member_use
              backgroundColor: MaterialStateProperty.all(Colors.orange),
              // ignore: deprecated_member_use
              padding: MaterialStateProperty.all(EdgeInsets.all(12)),
              // ignore: deprecated_member_use
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            child: Text("pay \$${carttt.price}", style: TextStyle(fontSize: 19)),
          ),
        ],
      ),
    );
  }
}
