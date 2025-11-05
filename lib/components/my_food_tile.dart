import 'package:flutter/material.dart';
import 'package:food_delivery_app_1/models/food.dart';

class FoodTile extends StatelessWidget {
  final Food food;
  final Function()? onTap;

  const FoodTile({super.key, required this.food, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                // text food details
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(food.name),
                    Text(
                      '\$${food.price}',
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary),
                    ),
                    const SizedBox(height: 10),
                    Text(food.description,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.inversePrimary,
                        )),
                  ],
                )),

                const SizedBox(width: 15,),
                // food image
                ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      food.imagePath,
                      height: 120,
                    )),
              ],
            ),
          ),
        ),
        // divider line
        Divider(
          color: Theme.of(context).colorScheme.tertiary,
          endIndent: 25,
          indent: 25,
        )
      ],
    );
  }
}
