import 'package:flutter/material.dart';
import '../model/category_model.dart';

class CategoryController {

  List<CategoryModel> categories = [

    CategoryModel(
      name: "electronics",
      icon: Icons.computer,
    ),

    CategoryModel(
      name: "jewelery",
      icon: Icons.diamond,
    ),

    CategoryModel(
      name: "men's clothing",
      icon: Icons.man,
    ),

    CategoryModel(
      name: "women's clothing",
      icon: Icons.woman,
    ),
  ];
}

final categoryController =
CategoryController();