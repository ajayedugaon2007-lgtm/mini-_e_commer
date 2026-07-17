//
// import 'package:flutter/material.dart';
//
// import '../controller/cart_controller.dart';
// import '../controller/wishlist_controller.dart';
// import '../model/product_model.dart';
// import 'cart_screen.dart';
//
// class ProductDetailsScreen
//     extends StatefulWidget {
//
//   final ProductModel product;
//
//   const ProductDetailsScreen({
//     super.key,
//     required this.product,
//   });
//
//   @override
//   State<ProductDetailsScreen>
//   createState() =>
//       _ProductDetailsScreenState();
// }
//
// class _ProductDetailsScreenState
//     extends State<ProductDetailsScreen> {
//
//   int quantity = 1;
//
//   final WishlistController
//   wishlistController =
//   WishlistController();
//
//   @override
//   Widget build(
//       BuildContext context) {
//
//     double totalPrice =
//         (widget.product.price ?? 0) *
//             quantity;
//
//     return Scaffold(
//
//       backgroundColor:
//       Colors.grey.shade100,
//
//       appBar: AppBar(
//
//         title:
//         const Text(
//           "Product Details",
//         ),
//
//         centerTitle: true,
//
//         actions: [
//
//           IconButton(
//
//             onPressed: () {
//
//               setState(() {
//
//                 wishlistController
//                     .toggleWishlist(
//                   widget.product,
//                 );
//               });
//             },
//
//             icon: Icon(
//
//               wishlistController
//                   .isWishlist(
//                   widget.product)
//                   ? Icons.favorite
//                   : Icons.favorite_border,
//
//               color: Colors.red,
//             ),
//           ),
//         ],
//       ),
//
//       body:
//       SingleChildScrollView(
//
//         child: Column(
//
//           children: [
//
//             Container(
//
//               height: 260,
//
//               width:
//               double.infinity,
//
//               margin:
//               const EdgeInsets.all(
//                 15,
//               ),
//
//               padding:
//               const EdgeInsets.all(
//                 20,
//               ),
//
//               decoration:
//               BoxDecoration(
//
//                 color:
//                 Colors.white,
//
//                 borderRadius:
//                 BorderRadius.circular(
//                   20,
//                 ),
//               ),
//
//               child:
//               Image.network(
//
//                 widget.product.image ??
//                     "",
//
//                 fit:
//                 BoxFit.contain,
//
//                 errorBuilder:
//                     (
//                     a,
//                     b,
//                     c,
//                     ) {
//                   return const Icon(
//                     Icons.image,
//                     size: 100,
//                   );
//                 },
//               ),
//             ),
//
//             Container(
//
//               width:
//               double.infinity,
//
//               padding:
//               const EdgeInsets.all(
//                 20,
//               ),
//
//               decoration:
//               const BoxDecoration(
//
//                 color:
//                 Colors.white,
//
//                 borderRadius:
//                 BorderRadius.only(
//                   topLeft:
//                   Radius.circular(
//                     30,
//                   ),
//                   topRight:
//                   Radius.circular(
//                     30,
//                   ),
//                 ),
//               ),
//
//               child:
//               Column(
//
//                 crossAxisAlignment:
//                 CrossAxisAlignment
//                     .start,
//
//                 children: [
//
//                   Text(
//
//                     widget.product.title ??
//                         "",
//
//                     style:
//                     const TextStyle(
//                       fontSize:
//                       22,
//                       fontWeight:
//                       FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(
//                     height: 15,
//                   ),
//
//                   Row(
//
//                     children: [
//
//                       Container(
//
//                         padding:
//                         const EdgeInsets.symmetric(
//                           horizontal:
//                           12,
//                           vertical: 6,
//                         ),
//
//                         decoration:
//                         BoxDecoration(
//
//                           color:
//                           Colors.orange.shade100,
//
//                           borderRadius:
//                           BorderRadius.circular(
//                             20,
//                           ),
//                         ),
//
//                         child:
//                         Text(
//                           widget.product.category ??
//                               "",
//                         ),
//                       ),
//
//                       const Spacer(),
//
//                       const Icon(
//                         Icons.star,
//                         color:
//                         Colors.amber,
//                       ),
//
//                       const SizedBox(
//                         width: 5,
//                       ),
//
//                       Text(
//                         "${widget.product.rating?.rate ?? 0}",
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(
//                     height: 20,
//                   ),
//
//                   Text(
//
//                     widget.product.description ??
//                         "",
//
//                     style:
//                     TextStyle(
//                       color:
//                       Colors.grey.shade700,
//                       fontSize:
//                       16,
//                     ),
//                   ),
//
//                   const SizedBox(
//                     height: 20,
//                   ),
//
//                   Text(
//
//                     "₹ $totalPrice",
//
//                     style:
//                     const TextStyle(
//                       fontSize:
//                       28,
//                       color:
//                       Colors.orange,
//                       fontWeight:
//                       FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(
//                     height: 20,
//                   ),
//
//                   Center(
//
//                     child:
//                     Row(
//
//                       mainAxisAlignment:
//                       MainAxisAlignment
//                           .center,
//
//                       children: [
//
//                         CircleAvatar(
//
//                           backgroundColor:
//                           Colors.red,
//
//                           child:
//                           IconButton(
//
//                             onPressed:
//                                 () {
//
//                               if (quantity >
//                                   1) {
//
//                                 setState(
//                                       () {
//
//                                     quantity--;
//                                   },
//                                 );
//                               }
//                             },
//
//                             icon:
//                             const Icon(
//                               Icons.remove,
//                               color:
//                               Colors.white,
//                             ),
//                           ),
//                         ),
//
//                         Padding(
//
//                           padding:
//                           const EdgeInsets.symmetric(
//                             horizontal:
//                             25,
//                           ),
//
//                           child:
//                           Text(
//
//                             quantity
//                                 .toString(),
//
//                             style:
//                             const TextStyle(
//                               fontSize:
//                               22,
//                               fontWeight:
//                               FontWeight.bold,
//                             ),
//                           ),
//                         ),
//
//                         CircleAvatar(
//
//                           backgroundColor:
//                           Colors.green,
//
//                           child:
//                           IconButton(
//
//                             onPressed:
//                                 () {
//
//                               setState(
//                                     () {
//
//                                   quantity++;
//                                 },
//                               );
//                             },
//
//                             icon:
//                             const Icon(
//                               Icons.add,
//                               color:
//                               Colors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(
//                     height: 30,
//                   ),
//
//                   SizedBox(
//
//                     width:
//                     double.infinity,
//
//                     height:
//                     55,
//
//                     child:
//                     ElevatedButton.icon(
//
//                       style:
//                       ElevatedButton.styleFrom(
//                         backgroundColor:
//                         Colors.orange,
//                       ),
//
//                       onPressed:
//                           () {
//
//                         cartController
//                             .addToCart(
//                           widget.product,
//                           quantity,
//                         );
//
//                         ScaffoldMessenger.of(
//                             context)
//                             .showSnackBar(
//
//                           const SnackBar(
//                             content:
//                             Text(
//                               "Added To Cart",
//                             ),
//                           ),
//                         );
//
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder:
//                                 (_) =>
//                             const CartScreen(),
//                           ),
//                         );
//                       },
//
//                       icon:
//                       const Icon(
//                         Icons.shopping_cart,
//                         color:
//                         Colors.white,
//                       ),
//
//                       label:
//                       const Text(
//
//                         "Add To Cart",
//
//                         style:
//                         TextStyle(
//                           color:
//                           Colors.white,
//                           fontSize:
//                           20,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
