import 'package:flutter/material.dart';
import 'package:lanz_cash/assets/AppColors.dart';

class PopupMenu extends StatelessWidget {
  const PopupMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert), // 👈 three dots icon
      onSelected: (value) {
        switch (value) {
          case 'profile':
            // handle edit
            break;
          case 'withdrawal':
            // handle delete
            break;
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person, color: AppColors.neutral),
              SizedBox(width: 8),
              Text(
                'Profile',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'withdrawal',
          child: Row(
            children: [
              Icon(Icons.money, color: AppColors.neutral),
              SizedBox(width: 8),
              Text(
                'Withdrawals',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: AppColors.neutral),
              SizedBox(width: 8),
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
