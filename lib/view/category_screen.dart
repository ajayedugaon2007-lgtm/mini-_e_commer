import 'package:flutter/material.dart';
import '../model/category_model.dart';

class CategoryCard
    extends StatelessWidget {

  final CategoryModel category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 5,

      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(
            15),
      ),

      child: ListTile(

        leading:
        CircleAvatar(

          backgroundColor:
          Colors.orange
              .shade100,

          child: Icon(
            category.icon,
            color:
            Colors.orange,
          ),
        ),

        title: Text(
          category.name,

          style:
          const TextStyle(
            fontSize: 18,
            fontWeight:
            FontWeight.bold,
          ),
        ),

        trailing:
        const Icon(
          Icons.arrow_forward_ios,
        ),

        onTap: onTap,
      ),
    );
  }
}