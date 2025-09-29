import 'package:flutter/material.dart';

import '../model/category_product.dart';

class CategorySelector extends StatefulWidget {
  final List<Brand> brands;
  final Function(Brand selected) onCategorySelected;

  const CategorySelector({
    required this.brands,
    required this.onCategorySelected,
    super.key,
  });

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  int? selectedIndex;

  @override
  void initState() {
    super.initState();

    if (widget.brands.isNotEmpty) {
      selectedIndex = 0;

      // Trigger initial selection callback
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onCategorySelected(widget.brands[0]);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: widget.brands.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
              widget.onCategorySelected(widget.brands[index]);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              constraints: const BoxConstraints(minWidth: 100),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? Colors.green : Colors.transparent,
                border: Border.all(color: Colors.cyan.shade600, width: 2),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                widget.brands[index].name,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.cyan.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

