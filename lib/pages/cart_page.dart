import 'package:flutter/material.dart';
import 'package:flutter_application_3/components/cart.dart';
import 'package:flutter_application_3/models/shoe.dart';
import 'package:flutter_application_3/provider/shop_vm.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShoeProvider>(
      builder: (context, value, child) => Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 25),
        child: Column(
          children: [
            Text(
              'My Carts',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: value.getUserCart().length,
                itemBuilder: (context, index) {
                  Shoe individualShoe = value.getUserCart()[index];

                  return CartItems(shoe: individualShoe);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
