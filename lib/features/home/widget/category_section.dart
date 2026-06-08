import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/categories_data.dart';
import 'package:flutter_application_1/features/home/widget/category_card.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          child: SizedBox(
            height: 140,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return CategoryCard(
                  title: categories[index]["title"]!,
                  image: categories[index]["image"]!,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
