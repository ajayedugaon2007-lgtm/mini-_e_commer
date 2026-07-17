import 'package:flutter/material.dart';

class QuantityWidget
    extends StatelessWidget {

  final int quantity;

  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const QuantityWidget({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.center,

      children: [

        CircleAvatar(
          backgroundColor:
          Colors.red,

          child: IconButton(
            onPressed: onRemove,

            icon: const Icon(
              Icons.remove,
              color: Colors.white,
            ),
          ),
        ),

        Padding(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 25,
          ),

          child: Text(
            quantity.toString(),

            style:
            const TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ),

        CircleAvatar(
          backgroundColor:
          Colors.green,

          child: IconButton(
            onPressed: onAdd,

            icon: const Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}