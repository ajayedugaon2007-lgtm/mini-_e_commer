import 'package:flutter/material.dart';

class ProductImageWidget
    extends StatelessWidget {

  final String image;

  const ProductImageWidget({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 260,
      width: double.infinity,

      margin:
      const EdgeInsets.all(15),

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(
            20),
      ),

      child: Image.network(
        image,

        fit: BoxFit.contain,

        errorBuilder:
            (a, b, c) {
          return const Icon(
            Icons.image,
            size: 100,
          );
        },
      ),
    );
  }
}