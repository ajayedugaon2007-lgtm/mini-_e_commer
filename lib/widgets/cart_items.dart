import 'package:flutter/material.dart';
import '../model/cart_model.dart';

class CartItemCard extends StatelessWidget {
  final CartModel item;

  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,

      margin:
      const EdgeInsets.only(bottom: 15),

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Row(
          children: [
            Container(
              height: 90,
              width: 90,

              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius:
                BorderRadius.circular(10),
              ),

              child: Image.network(
                item.product.image ?? "",
                errorBuilder:
                    (a, b, c) =>
                const Icon(Icons.image),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  Text(
                    item.product.title ?? "",
                    maxLines: 2,
                    overflow:
                    TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "₹ ${item.product.price}",

                    style:
                    const TextStyle(
                      color: Colors.orange,
                      fontWeight:
                      FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      GestureDetector(
                        onTap: onDecrement,

                        child: Container(
                          padding:
                          const EdgeInsets.all(
                              5),

                          decoration:
                          BoxDecoration(
                            color:
                            Colors.orange,

                            borderRadius:
                            BorderRadius.circular(
                                8),
                          ),

                          child: const Icon(
                            Icons.remove,
                            color:
                            Colors.white,
                          ),
                        ),
                      ),

                      Padding(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 15,
                        ),

                        child: Text(
                          item.quantity
                              .toString(),

                          style:
                          const TextStyle(
                            fontSize: 18,
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: onIncrement,

                        child: Container(
                          padding:
                          const EdgeInsets.all(
                              5),

                          decoration:
                          BoxDecoration(
                            color:
                            Colors.orange,

                            borderRadius:
                            BorderRadius.circular(
                                8),
                          ),

                          child: const Icon(
                            Icons.add,
                            color:
                            Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: onDelete,
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}