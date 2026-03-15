import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody/components/my_quantity.dart';
import 'package:foody/models/cart_item.dart';
import 'package:foody/models/resturant.dart';
import 'package:provider/provider.dart';

class MyCartTile extends StatelessWidget {
  final CartItem cartItem;

  const MyCartTile({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Consumer<Restaurant>(
      builder:
          (context, restaurant, child) => Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(8.0),
            ),
            margin: const EdgeInsets.symmetric(
              horizontal: 25.0,
              vertical: 10.0,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //food image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.asset(
                          cartItem.food.imagePath,
                          height: 100,
                          width: 100,
                        ),
                      ),

                      const SizedBox(width: 10.0),

                      //name and price
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //food name
                          Text(cartItem.food.name),

                          //food price
                          Text('\$' + cartItem.food.price.toString(), style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                          ),),
                          const SizedBox(height: 10.0,),

                          //increment or decrement quality
                          MyQuantity(
                            food: cartItem.food,
                            quantity: cartItem.quantity,
                            onDecrement: () {
                              restaurant.removeFromCart(cartItem);
                            },
                            onIncrement: () {
                              restaurant.addToCart(
                                cartItem.food,
                                cartItem.selectedAddons,
                              );
                            },
                          ),
                        ],
                      ),

                      const Spacer(),

                    ],
                  ),
                ),
                //addons
                SizedBox(
                  height: cartItem.selectedAddons.isEmpty ? 0 : 60,
                  child: ListView(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    scrollDirection: Axis.horizontal,
                    children:
                        cartItem.selectedAddons
                            .map(
                              (addon) => FilterChip(
                                label: Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Row(
                                    children: [
                                      //addon name
                                      Text(addon.name),

                                      //addon price
                                      Text('\$' + addon.price.toString()),
                                    ],
                                  ),
                                ),
                                shape: StadiumBorder(
                                  side: BorderSide(
                                    color: Theme.of(context).colorScheme.primary
                                  ),
                                ),
                                onSelected: (value) {},
                                backgroundColor: Theme.of(context).colorScheme.secondary,
                                labelStyle: TextStyle(
                                  color: Theme.of(context).colorScheme.inversePrimary,
                                  fontSize: 12.0,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
