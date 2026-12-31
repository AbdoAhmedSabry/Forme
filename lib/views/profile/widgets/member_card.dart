import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/user_profile.dart';

class MemberCard extends StatelessWidget {
  const MemberCard({super.key, required this.user, required this.onEdit});

  final UserProfile user;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.primarySoft,
                  child: Text(user.name.isEmpty ? '?' : user.name[0].toUpperCase(), style: shopText(22)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: shopText(21, FontWeight.w800, AppColors.surface)),
                      Text(user.email, style: shopText(13, FontWeight.w500, AppColors.textOnDarkMuted)),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: onEdit,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(51, 28),
                    backgroundColor: AppColors.primarySoft,
                    foregroundColor: AppColors.primaryDark,
                  ),
                  child: const Text('Edit'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text('FORME MEMBER  /  EST. 2026', style: shopText(10, FontWeight.w800, AppColors.textOnDarkMuted)),
          ],
        ),
      );
}
