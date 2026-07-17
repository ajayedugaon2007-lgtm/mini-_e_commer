class ProductModel {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  Rating? rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    this.rating,
  });

  factory ProductModel.fromJson(
      Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      title: json["title"],
      price:
      json["price"].toDouble(),
      description:
      json["description"],
      category:
      json["category"],
      image: json["image"],

      rating:
      json["rating"] == null
          ? null
          : Rating.fromJson(
        json["rating"],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "price": price,
      "description": description,
      "category": category,
      "image": image,
      "rating": rating?.toJson(),
    };
  }
}

class Rating {
  double rate;
  int count;

  Rating({
    required this.rate,
    required this.count,
  });

  factory Rating.fromJson(
      Map<String, dynamic> json) {
    return Rating(
      rate:
      (json["rate"] ?? 0)
          .toDouble(),

      count:
      json["count"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "rate": rate,
      "count": count,
    };
  }
}