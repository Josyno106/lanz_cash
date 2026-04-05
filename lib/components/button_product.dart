import 'package:flutter/material.dart';
import 'package:lanz_cash/assets/AppColors.dart';

class ButtonProduct extends StatelessWidget {
  final bool isFeatured;

  final Function()? onTap;
  const ButtonProduct({
    super.key,
    required this.onTap,
    required this.isFeatured,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(18.0),
        margin: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isFeatured ? AppColors.primary : AppColors.neutral1,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Center(
          child: Text(
            "BUY NOW",
            style: TextStyle(
              color: isFeatured ? Colors.white : Colors.grey[800],
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
