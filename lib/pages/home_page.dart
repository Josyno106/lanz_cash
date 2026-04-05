import 'package:flutter/material.dart';
import 'package:lanz_cash/assets/AppColors.dart';
import 'package:lanz_cash/components/offer_card.dart';
import 'package:lanz_cash/components/package_card.dart';
import 'package:lanz_cash/components/popup_menu.dart';
import 'package:lanz_cash/core/product_template.dart';
import 'package:toastification/toastification.dart';

class HomePage extends StatelessWidget {
  final List<ProductTemplate> products = [
    ProductTemplate(
      packageName: "Starter Plan",
      packagePrice: 500,
      packageCommision: 10,
      isPackageFeatured: false,
    ),
    ProductTemplate(
      packageName: "Bronze Plan",
      packagePrice: 1500,
      packageCommision: 15,
      isPackageFeatured: false,
    ),
    ProductTemplate(
      packageName: "Silver Plan",
      packagePrice: 2500,
      packageCommision: 16.5,
      isPackageFeatured: true,
    ),
    ProductTemplate(
      packageName: "Gold plan",
      packagePrice: 5000,
      packageCommision: 18.5,
      isPackageFeatured: false,
    ),
    ProductTemplate(
      packageName: "Platinum Plan",
      packagePrice: 10000,
      packageCommision: 20,
      isPackageFeatured: false,
    ),
    ProductTemplate(
      packageName: "Diamond Plan",
      packagePrice: 20000,
      packageCommision: 20,
      isPackageFeatured: false,
    ),
    ProductTemplate(
      packageName: "Elite Plan",
      packagePrice: 40000,
      packageCommision: 20.5,
      isPackageFeatured: false,
    ),
    ProductTemplate(
      packageName: "Elite Premium",
      packagePrice: 70000,
      packageCommision: 22,
      isPackageFeatured: false,
    ),
  ];

  HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu, color: AppColors.primary),
        title: Text(
          "Lanz Cash",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
          ),
        ),
        actions: [PopupMenu()],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              OfferCard(),
              Column(
                children: products.asMap().entries.map((entry) {
                  int index = entry.key;
                  ProductTemplate product = entry.value;
                  return PackageCard(
                    planName: product.packageName,
                    featurePriceLabel: product.packagePrice,
                    featureCommission: product.packageCommision,
                    isFeatured: product.isPackageFeatured,
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
