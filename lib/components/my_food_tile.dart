import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/food.dart';

class MyFoodTile extends StatelessWidget {
  final Food food;
  final void Function()? onTap;

  const MyFoodTile({super.key, required this.onTap, required this.food});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Row(
              children: [
                //text food details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(food.name),
                      Text('\$' + food.price.toString(), style: TextStyle(color: Theme.of(context).colorScheme.primary),),
                      const SizedBox(height: 10.0,),
                      Text(food.description, style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
                    ],
                  ),
                ),

                const SizedBox(width: 15.0,),

                //food image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(food.imagePath, height: 120,)),
              ],
            ),
          ),
        ),

        Divider(color: Theme.of(context).colorScheme.tertiary,endIndent: 25, indent: 25,),
      ],
    );
  }
}
