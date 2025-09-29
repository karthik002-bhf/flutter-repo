import 'package:flutter/material.dart';

import '../model/category_product.dart';

class ServicesSelector extends StatefulWidget {
  final List<String> services;
  final Function(String selected) onServiceSelected;

  const ServicesSelector({
    required this.services,
    required this.onServiceSelected,
    super.key,
  });

  @override
  State<ServicesSelector> createState() => _ServicesSelectorState();
}

class _ServicesSelectorState extends State<ServicesSelector> {
  int? selectedIndex;

  @override
  void initState() {
    super.initState();

    if (widget.services.isNotEmpty) {
      selectedIndex = 0;

      // Trigger initial selection callback
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onServiceSelected(widget.services[0]);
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
        itemCount: widget.services.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
              widget.onServiceSelected(widget.services[index]);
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
                widget.services[index],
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

