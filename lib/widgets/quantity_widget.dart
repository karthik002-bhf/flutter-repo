import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class QuantityView extends StatefulWidget {
  final double initialQuantity;
  final bool isDecimal; // NEW: allows decimal or int mode
  final Function(double)? onQuantityChanged; // callback with double
final bool  isMobile ;
  const QuantityView({
    this.isMobile =false,
    Key? key,
    this.initialQuantity = 1,
    this.isDecimal = false,
    this.onQuantityChanged,
  }) : super(key: key);

  @override
  _QuantityViewState createState() => _QuantityViewState();
}

class _QuantityViewState extends State<QuantityView> {
  late double quantity;

  @override
  void initState() {
    super.initState();
    quantity = widget.initialQuantity;
  }

  void updateQuantity(double newQuantity) {
    setState(() {
      // Prevent going below 0.1 if decimal, or below 1 if integer
      if (widget.isDecimal) {
        if (newQuantity >= 0.1) quantity = newQuantity;
      } else {
        if (newQuantity >= 1) quantity = newQuantity;
      }
    });

    widget.onQuantityChanged?.call(quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.isMobile?80:100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Minus button
          IconButton(
            onPressed: () {
              updateQuantity(quantity - (widget.isDecimal ? 0.1 : 1));
            },
            icon: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (widget.isDecimal ? quantity > 0.1 : quantity > 1)
                    ? Colors.blue.shade100
                    : Colors.grey.shade300,
              ),
              child: Icon(
                size:  widget.isMobile?18:30,
                Icons.remove,
                color: (widget.isDecimal ? quantity > 0.1 : quantity > 1)
                    ? Colors.blue
                    : Colors.grey,
              ),
            ),
            splashRadius: 17,
          ),

          // Quantity value
          Expanded(child:
          Container(
            padding: const EdgeInsets.symmetric(vertical: 1),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: Colors.grey.shade200),
                right: BorderSide(color: Colors.grey.shade200),
              ),
            ),
            child: Text(
              widget.isDecimal
                  ? quantity.toStringAsFixed(1) // show 1 decimal place
                  : quantity.toInt().toString(), // show int
              textAlign: TextAlign.center,
              style:  TextStyle(
                  fontSize: widget.isMobile?14:20, fontWeight: FontWeight.bold),
            ),
          ),),

          // Plus button
          IconButton(
            onPressed: () {
              updateQuantity(quantity + (widget.isDecimal ? 0.1 : 1));
            },
            icon: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.shade100,
              ),
              child:  Icon(size:  widget.isMobile?18:30,Icons.add, color: Colors.blue),
            ),
            splashRadius: 17,
          ),
        ],
      ),
    );
  }
}

