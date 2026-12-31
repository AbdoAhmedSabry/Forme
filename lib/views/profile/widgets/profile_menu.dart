import 'package:forme/views/orders/orders_view.dart';
import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  static const items = [
    (Icons.inventory_2_outlined, 'Orders', 'Track and manage purchases'),
    (Icons.location_on_outlined, 'Saved addresses', 'Manage your delivery details'),
    (Icons.credit_card, 'Payment methods', 'Cards and billing'),
    (Icons.settings_outlined, 'Settings', 'Preferences and privacy'),
    (Icons.help_outline, 'Help & support', 'We’re here to help'),
  ];

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.border),
        ),
        child: Column(
          children: [
            for (final (icon, title, subtitle) in items)
              ListTile(
                leading: CircleAvatar(radius: 17, backgroundColor: AppColors.primarySoft, child: Icon(icon, size: 17)),
                title: Text(title, style: shopText(14)),
                subtitle: Text(subtitle, style: shopText(12, FontWeight.w500, AppColors.textSecondary)),
                trailing: const Icon(Icons.chevron_right, size: 18),
                onTap: () => title == 'Orders'
                    ? Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersView()))
                    : ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon'))),
              ),
          ],
        ),
      );
}
