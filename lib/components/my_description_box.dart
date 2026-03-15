import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDescriptionBox extends StatelessWidget {
  const MyDescriptionBox({super.key});

  @override
  Widget build(BuildContext context) {

    //textStyle
    var myPrimaryTextSyle = TextStyle(color: Theme.of(context).colorScheme.inversePrimary);
    var mySecondatyTextStyle = TextStyle(color: Theme.of(context).colorScheme.primary);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
        borderRadius: BorderRadius.circular(8.0),
      ),
      padding: EdgeInsets.all(25.0),
      margin: const EdgeInsets.only(left: 25.0, right: 25.0, bottom: 25.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //delivery fee
          Column(
            children: [
              Text('\$0.99', style: myPrimaryTextSyle,),
              Text('Delivery Fee'),
            ],
          ),

          //delivery time
          Column(
            children: [
              Text('15-30 min', style: mySecondatyTextStyle,),
              Text('Delivery time'),
            ],
          )
        ],
      ),
    );
  }
}
