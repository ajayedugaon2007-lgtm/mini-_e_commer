import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';

import '../controller/dashbord_controller.dart';
import '../controller/wishlist_controller.dart';
import '../model/product_model.dart';
import 'product_detailes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  List bannerImages = [
    "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800",
    "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800",
    "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800",
    "https://images.unsplash.com/photo-1512436991641-6745cdb1723?w=800",
  ];

  List<ProductModel>
  allProducts = [];

  List<ProductModel>
  filteredProducts = [];

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future loadProducts() async {
    allProducts =
    await DashboardController()
        .getProducts();

    setState(() {
      filteredProducts =
          allProducts;
    });
  }

  void searchProduct(
      String value) {
    setState(() {
      filteredProducts =
          allProducts.where(
                (e) {
              return e.title
                  .toLowerCase()
                  .contains(
                value.toLowerCase(),
              );
            },
          ).toList();
    });
  }

  void filterCategory(
      String category) {
    setState(() {
      if (category == "all") {
        filteredProducts =
            allProducts;
      } else {
        filteredProducts =
            allProducts.where(
                  (e) {
                return e.category ==
                    category;
              },
            ).toList();
      }
    });
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FA),

      body: SafeArea(
        child:
        SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome,",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              "Find Your Style",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.notifications_none, color: Colors.orange),
                            onPressed: () {},
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 20),
                    /// SEARCH
                    TextField(
                      onChanged:
                      searchProduct,

                      decoration:
                      InputDecoration(
                        hintText:
                        "Search Product...",

                        prefixIcon:
                        const Icon(
                          Icons.search,
                          color: Colors.orange,
                        ),

                        filled: true,

                        fillColor:
                        Colors.grey.shade100,

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              15),

                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(
                    15),
                child: Column(
                  children: [
                    const SizedBox(height: 5),
                    /// BANNER
                CarouselSlider.builder(
                  itemCount:
                  bannerImages
                      .length,

                  options:
                  CarouselOptions(
                    height: 180,
                    autoPlay: true,
                    viewportFraction:
                    1,
                  ),

                  itemBuilder:
                      (
                      context,
                      index,
                      realIndex,
                      ) {
                    return Container(
                      clipBehavior:
                      Clip.antiAlias,

                      decoration:
                      BoxDecoration(
                        color: Colors
                            .orange
                            .shade100,

                        borderRadius:
                        BorderRadius.circular(
                            25),
                      ),

                      child: Row(
                        children: [

                          Expanded(
                            child:
                            Padding(
                              padding:
                              const EdgeInsets.all(
                                  20),

                              child:
                              Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  const Text(
                                    "Super Sale\nDiscount",

                                    style:
                                    TextStyle(
                                      fontSize:
                                      25,

                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      10),

                                  ElevatedButton(
                                    onPressed:
                                        () {},

                                    child:
                                    const Text(
                                      "Shop Now",
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),

                          Expanded(
                            child:
                            Image.network(
                              bannerImages[
                              index],

                              fit:
                              BoxFit.cover,

                              width:
                              double.infinity,

                              height:
                              double.infinity,
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(
                    height: 20),

                /// CATEGORY
                SizedBox(
                  height: 100,

                  child: ListView(
                    scrollDirection:
                    Axis.horizontal,

                    children: [

                      category(
                        Icons.apps,
                        "All",
                            () {
                          filterCategory(
                              "all");
                        },
                      ),

                      category(
                        Icons.computer,
                        "Electronic",
                            () {
                          filterCategory(
                              "electronics");
                        },
                      ),

                      category(
                        Icons.watch,
                        "Jewelry",
                            () {
                          filterCategory(
                              "jewelery");
                        },
                      ),

                      category(
                        Icons.man,
                        "Men",
                            () {
                          filterCategory(
                              "men's clothing");
                        },
                      ),

                      category(
                        Icons.woman,
                        "Women",
                            () {
                          filterCategory(
                              "women's clothing");
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                    height: 20),

                const Align(
                  alignment:
                  Alignment.centerLeft,

                  child: Text(
                    "Special For You",

                    style:
                    TextStyle(
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 20),

                /// PRODUCTS
                GridView.builder(
                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount:
                  filteredProducts
                      .length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:
                    2,

                    childAspectRatio:
                    .63,

                    crossAxisSpacing:
                    10,

                    mainAxisSpacing:
                    10,
                  ),

                  itemBuilder:
                      (
                      context,
                      index,
                      ) {

                    ProductModel
                    product =
                    filteredProducts[
                    index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                ProductDetailsScreen(
                                  product:
                                  product,
                                ),
                          ),
                        );
                      },

                      child: Card(
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                              20),
                        ),

                        child:
                        Padding(
                          padding:
                          const EdgeInsets.all(
                              10),

                          child:
                          Column(
                            children: [

                              Align(
                                alignment:
                                Alignment.topRight,

                                child:
                                IconButton(
                                  onPressed:
                                      () async {
                                    await context.read<WishlistController>()
                                        .toggleWishlist(
                                      product,
                                    );
                                    setState(() {});
                                  },

                                  icon:
                                  Icon(
                                    context.watch<WishlistController>()
                                        .isWishlist(
                                        product)
                                        ? Icons.favorite
                                        : Icons.favorite_border,

                                    color:
                                    Colors.red,
                                  ),
                                ),
                              ),

                              Expanded(
                                child:
                                Image.network(
                                  product.image,

                                  fit:
                                  BoxFit.contain,
                                ),
                              ),

                              const SizedBox(
                                  height:
                                  10),

                              Text(
                                product.title,

                                maxLines:
                                2,

                                overflow:
                                TextOverflow.ellipsis,

                                style:
                                const TextStyle(
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(
                                  height:
                                  10),

                              Text(
                                "\$${product.price}",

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
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ],
      ),
    ),
  ),
);
}

  Widget category(
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: 90,

        margin:
        const EdgeInsets.only(
            right: 10),

        child: Column(
          children: [

            CircleAvatar(
              radius: 30,
              backgroundColor:
              Colors.white,

              child:
              Icon(icon),
            ),

            const SizedBox(
                height: 10),

            Text(title),
          ],
        ),
      ),
    );
  }
}