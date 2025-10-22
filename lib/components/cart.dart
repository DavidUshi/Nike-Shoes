import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/shoe.dart';
import 'package:flutter_application_3/provider/shop_vm.dart';
import 'package:provider/provider.dart';

class CartItems extends StatelessWidget {
  final Shoe shoe;
  const CartItems({super.key, required this.shoe});

  @override
  Widget build(BuildContext context) {
    void removeCartItems() {
      Provider.of<ShoeProvider>(context, listen: false).removeCartItems(shoe);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Image.asset(shoe.imagePath),
        title: Text(shoe.name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('\$${shoe.price}'),
        trailing: IconButton(
          onPressed: removeCartItems,
          icon: Icon(Icons.delete_forever),
        ),
      ),
    );
  }
}
