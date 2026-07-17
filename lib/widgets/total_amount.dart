import 'package:flutter/material.dart';

class TotalAmountWidget
    extends StatelessWidget {
  final double total;

  const TotalAmountWidget({
    super.key,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
      const EdgeInsets.all(15),

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color:
        Colors.orange.shade100,

        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Column(
        children: [
          const Text(
            "Total Amount",

            style: TextStyle(
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "₹ $total",

            style: const TextStyle(
              fontSize: 28,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}