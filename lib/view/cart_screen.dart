import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/cart_controller.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() =>
      _CartScreenState();
}

class _CartScreenState
    extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    var cartProvider = context.watch<CartController>();
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "My Cart",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount:
              CartController
                  .cartItems.length,

              itemBuilder:
                  (context, index) {

                var item =
                CartController
                    .cartItems[index];

                return Container(
                  margin:
                  const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 6,
                  ),

                  padding:
                  const EdgeInsets.all(
                      12),

                  decoration:
                  BoxDecoration(
                    color:
                    Colors.white,

                    borderRadius:
                    BorderRadius.circular(
                        22),

                    boxShadow: const [
                      BoxShadow(
                        color:
                        Colors.black12,
                        blurRadius:
                        6,
                      ),
                    ],
                  ),

                  child: Row(
                    children: [

                      /// IMAGE
                      Container(
                        height: 75,
                        width: 75,

                        padding:
                        const EdgeInsets
                            .all(8),

                        decoration:
                        BoxDecoration(
                          color: Colors
                              .grey.shade100,

                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),

                        child:
                        Image.network(
                          item.product
                              .image,
                          fit:
                          BoxFit.contain,
                        ),
                      ),

                      const SizedBox(
                          width: 12),

                      /// DETAILS
                      Expanded(
                        child:
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                          children: [

                            Text(
                              item.product
                                  .title,

                              maxLines:
                              2,

                              overflow:
                              TextOverflow
                                  .ellipsis,

                              style:
                              const TextStyle(
                                fontSize:
                                15,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                                height:
                                5),

                            Text(
                              item.product
                                  .category,

                              style:
                              TextStyle(
                                color:
                                Colors.grey.shade600,
                                fontSize:
                                12,
                              ),
                            ),

                            const SizedBox(
                                height:
                                8),

                            Row(
                              children: [

                                Text(
                                  "\$${item.product.price}",

                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.orange,
                                    fontSize:
                                    18,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                const Spacer(),

                                CircleAvatar(
                                  radius:
                                  18,

                                  backgroundColor:
                                  Colors.red.shade50,

                                  child:
                                  IconButton(
                                    padding:
                                    EdgeInsets.zero,

                                    onPressed:
                                        () async {
                                      await context.read<CartController>().removeItem(index);
                                      setState(() {});
                                    },

                                    icon:
                                    const Icon(
                                      Icons.delete,
                                      color:
                                      Colors.red,
                                      size:
                                      20,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                                height:
                                10),

                            Container(
                              height:
                              35,
                              width:
                              95,

                              decoration:
                              BoxDecoration(
                                color: Colors
                                    .grey
                                    .shade100,

                                borderRadius:
                                BorderRadius.circular(
                                    20),
                              ),

                              child:
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,

                                children: [

                                  InkWell(
                                    onTap:
                                        () async {
                                      await context.read<CartController>().decrement(index);
                                      setState(() {});
                                    },

                                    child:
                                    const Icon(
                                      Icons.remove,
                                      size:
                                      18,
                                    ),
                                  ),

                                  Text(
                                    "${item.quantity}",

                                    style:
                                    const TextStyle(
                                      fontSize:
                                      16,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  InkWell(
                                    onTap:
                                        () async {
                                      await context.read<CartController>().increment(index);
                                      setState(() {});
                                    },

                                    child:
                                    const Icon(
                                      Icons.add,
                                      size:
                                      18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          /// BOTTOM SECTION
          Container(
            padding:
            const EdgeInsets.fromLTRB(
              20,
              18,
              20,
              20,
            ),

            decoration:
            const BoxDecoration(
              color:
              Colors.white,

              borderRadius:
              BorderRadius.only(
                topLeft:
                Radius.circular(
                    30),
                topRight:
                Radius.circular(
                    30),
              ),
            ),

            child: Column(
              mainAxisSize:
              MainAxisSize.min,

              children: [

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

                  children: [

                    Text(
                      "Subtotal",

                      style:
                      TextStyle(
                        color:
                        Colors.grey,
                        fontSize:
                        17,
                      ),
                    ),

                    Text(
                      "\$${cartProvider.getTotal().toStringAsFixed(2)}",

                      style:
                      const TextStyle(
                        fontSize:
                        17,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height:
                    10),

                const Divider(),

                const SizedBox(
                    height:
                    10),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

                  children: [

                    const Text(
                      "Total",

                      style:
                      TextStyle(
                        fontSize:
                        20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(
                      "\$${cartProvider.getTotal().toStringAsFixed(2)}",

                      style:
                      const TextStyle(
                        color:
                        Colors.orange,
                        fontSize:
                        20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height:
                    15),

                SizedBox(
                  width:
                  double.infinity,
                  height:
                  45,

                  child:
                  ElevatedButton(
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      Colors.orange,

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                            30),
                      ),
                    ),

                    onPressed:
                        () {
                      ScaffoldMessenger.of(
                          context)
                          .showSnackBar(
                        const SnackBar(
                          content:
                          Text(
                            "Order Placed Successfully",
                          ),
                        ),
                      );
                    },

                    child:
                    const Text(
                      "Checkout",

                      style:
                      TextStyle(
                        color:
                        Colors.white,
                        fontSize:
                        18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}