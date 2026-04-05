import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:lanz_cash/assets/AppColors.dart';
import 'package:lanz_cash/components/button_product.dart';
import 'package:toastification/toastification.dart';

class PackageCard extends StatelessWidget {
  final String planName;
  final double featurePriceLabel;
  final double featureCommission;
  final bool isFeatured;

  const PackageCard({
    super.key,
    required this.planName,
    required this.featurePriceLabel,
    required this.featureCommission,
    required this.isFeatured,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 15),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: isFeatured
            ? Border.all(color: AppColors.primary, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            spreadRadius: 2,
            blurRadius: 7,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  planName,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[900],
                  ),
                ),
                ?isFeatured
                    ? Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Featured',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : null,
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, //
              children: [
                Row(
                  children: [
                    Icon(Icons.check, color: AppColors.primary, size: 20),
                    Container(
                      margin: EdgeInsets.only(left: 4),
                      child: Text(
                        "Withdral daily",
                        style: TextStyle(
                          color: AppColors.neutral,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.check, color: AppColors.primary, size: 20),
                    Container(
                      margin: EdgeInsets.only(left: 4),
                      child: Text(
                        "$featureCommission %",
                        style: TextStyle(
                          color: AppColors.neutral,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 1),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 10,
                ),
                child: Text(
                  "Ksh. $featurePriceLabel",
                  style: TextStyle(
                    color: Colors.grey[900],
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          ButtonProduct(
            onTap: () => {
              toastification.show(
                context: context, // optional if you use ToastificationWrapper
                title: Text(planName),
                autoCloseDuration: const Duration(seconds: 5),
              ),
            },
            isFeatured: isFeatured,
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}
