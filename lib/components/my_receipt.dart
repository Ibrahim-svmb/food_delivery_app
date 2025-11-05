import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/restaurant.dart';

class MyReceipt extends StatelessWidget {
  const MyReceipt({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(right: 25, left: 25, bottom: 25),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Thanks you for you order !'),
              const SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  border:
                      Border.all(color: Theme.of(context).colorScheme.secondary),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(25),
                child: Consumer<Restaurant>(
                    builder: (context, restaurant, child) =>
                        Text(restaurant.displayCartReceipt())
                ),
              ),
              const SizedBox(height: 25),
              Consumer<Restaurant>(
                  builder: (context, restaurant, child) =>
                      Text(restaurant.estimatedDeliveryTime())
              )
              // const Text('Estimated delivery time is : ${Restaurant.estimatedDeliveryTime()}'),

            ],
          ),
        ),
      ),
    );
  }
}
