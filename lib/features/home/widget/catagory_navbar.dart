import 'package:flutter/material.dart';

class CategoryNavbar extends StatefulWidget {
  final List<String> categories;
  final int selectedIndex;
  final Function(int) onCategorySelected;

  const CategoryNavbar({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  State<CategoryNavbar> createState() => _CategoryNavbarState();
}

class _CategoryNavbarState extends State<CategoryNavbar> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.categories.length,
        itemBuilder: (context, index) {
          final isSelected = index == widget.selectedIndex;
          return GestureDetector(
            onTap: () => widget.onCategorySelected(index),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color.fromARGB(255, 247, 246, 246)
                    : const Color.fromARGB(255, 253, 252, 252),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Text(widget.categories[index])),
            ),
          );
        },
      ),
    );
  }
}
