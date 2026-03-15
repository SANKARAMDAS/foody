import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody/models/resturant.dart';
import 'package:provider/provider.dart';

class MyReceipt extends StatelessWidget {
  const MyReceipt({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, top: 25.0 ,right: 25.0, bottom: 25.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Thank you for your order!'),
            const SizedBox(height: 25.0),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.secondary,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.all(25.0),
              child: Consumer<Restaurant>(builder: (context, restaurant, child) => Text(restaurant.displayCartReceipt(),),),
            ),
            const SizedBox(height: 25.0),
            const Text('Estimate Delivery time is: 4:49 PM')
          ],
        ),
      ),
    );
  }
}
