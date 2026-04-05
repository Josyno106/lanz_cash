import 'package:flutter/material.dart';
import 'package:lanz_cash/assets/AppColors.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 15),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 26),
      decoration: BoxDecoration(
        color: AppColors.offeraccent,
        borderRadius: BorderRadius.circular(10),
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
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.tertiary1,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'LIMITED OFFER',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Tailored',
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w700,
              color: AppColors.offerText,
            ),
          ),
          SizedBox(height: 1),
          Text(
            'Commissions',
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w700,
              color: AppColors.offerText,
            ),
          ),
          SizedBox(height: 1),
          Text(
            'Daily',
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w700,
              color: AppColors.offerText,
            ),
          ),

          SizedBox(height: 10),
          Text(
            'Choose the the package that best suits your expected daily commision!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
