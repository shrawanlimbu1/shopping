import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/category_tabs_data.dart';
import 'package:flutter_application_1/features/home/widget/popular_products_card.dart';
import 'package:flutter_application_1/data/products_data.dart';

class PopularProduct extends StatefulWidget {
  const PopularProduct({super.key});

  @override
  State<PopularProduct> createState() => _PopularProductState();
}

class _PopularProductState extends State<PopularProduct> {
  String selectedCategory = "FASHION";
  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((p) {
      return (p["category"] ?? "").toString().toUpperCase() ==
          selectedCategory.toUpperCase();
    }).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Text(
            "Popular Products",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),

        const Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            "Do not miss the current offers untill the end of march.",
            style: TextStyle(color: Colors.grey),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: productTabs.length,
            itemBuilder: (context, index) {
              final Tab = productTabs[index];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = Tab;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: selectedCategory == Tab
                        ? Colors.black
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    Tab,
                    style: TextStyle(
                      color: selectedCategory == Tab
                          ? Colors.white
                          : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),
        if (filteredProducts.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: Text("No products found")),
          ),

        SizedBox(
          height: 320,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            physics: AlwaysScrollableScrollPhysics(),
            clipBehavior: Clip.none,
            itemCount: filteredProducts.length,
            itemBuilder: (context, index) {
              final product = filteredProducts[index];

              return SizedBox(
                width: 180,
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ProductCard(
                    name: product["name"],
                    price: product["price"].toDouble(),
                    oldPrice: product["oldPrice"]?.toDouble(),
                    rating: product["rating"].toDouble(),
                    image: product["image"],
                    discount: product["discount"],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
