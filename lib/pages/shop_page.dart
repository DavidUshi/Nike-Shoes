import 'package:flutter/material.dart';
import 'package:flutter_application_3/components/shoe_tile.dart';
import 'package:flutter_application_3/provider/shop_vm.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShoeProvider>();
    var shoes = provider.shoes;
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Search',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  Icon(Icons.search, color: Colors.black87),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 25.0),
              child: Text(
                'Everyone flies.. some fly longer than others',
                style: TextStyle(color: Color.fromARGB(255, 103, 102, 102)),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Hot Picks 🔥',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  Text(
                    'See all',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(bottom: 20),
                scrollDirection: Axis.horizontal,
                itemCount: shoes.length,

                itemBuilder: (context, index) {
                  final shoe = shoes[index];
                  return ShoeTile(
                    shoe: shoe,
                    onTap: () {
                      provider.addCartItems(shoe);

                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Added to you Cart.'),
                          content: Text(
                            '${shoe.name} has been added to your cart',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                'Ok',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Divider(color: Colors.grey[300]),
            ),
          ],
        ),
      ),
    );
  }
}
