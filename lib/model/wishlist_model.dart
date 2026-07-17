import '../model/product_model.dart';

class WishlistController {
  static final WishlistController instance =
  WishlistController._internal();

  WishlistController._internal();

  factory WishlistController() {
    return instance;
  }

  List<ProductModel> wishlistItems = [];

  void toggleWishlist(ProductModel product) {
    if (isWishlist(product)) {
      wishlistItems.removeWhere(
            (item) => item.id == product.id,
      );
    } else {
      wishlistItems.add(product);
    }
  }

  bool isWishlist(ProductModel product) {
    return wishlistItems.any(
          (item) => item.id == product.id,
    );
  }
}