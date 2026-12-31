import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/profile/profile_cubit.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/user_profile.dart';
import 'package:forme/services/profile_repository.dart';
import 'package:forme/views/profile/widgets/member_card.dart';
import 'package:forme/views/profile/widgets/profile_menu.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  Future<void> edit(BuildContext context, UserProfile user) async {
    final cubit = context.read<ProfileCubit>();
    final messenger = ScaffoldMessenger.of(context);
    var name = user.name;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Edit name'),
        content: TextFormField(initialValue: name, onChanged: (value) => name = value),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, true), child: const Text('Save')),
        ],
      ),
    );
    if (saved != true || name.trim().isEmpty) return;
    if (!await cubit.save(name.trim())) {
      messenger.showSnackBar(const SnackBar(content: Text('Could not save')));
    }
  }

  Future<void> logout(BuildContext context) async {
    final navigator = Navigator.of(context);
    final shop = context.read<ShopCubit>();
    if (await context.read<ProfileCubit>().logout()) {
      shop.reset();
      navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => ProfileCubit(ProfileRepository())..load(),
        child: Scaffold(
          appBar: AppBar(title: const Text('My Profile')),
          body: BlocBuilder<ProfileCubit, UserProfile?>(
            builder: (context, user) => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Text('MEMBER SPACE', style: shopText(10)),
                    const SizedBox(height: 14),
                    if (user != null) FadeIn(child: MemberCard(user: user, onEdit: () => edit(context, user))),
                    const SizedBox(height: 14),
                    const FadeIn(index: 2, child: ProfileMenu()),
                    const SizedBox(height: 14),
                    TextButton.icon(
                      onPressed: () => logout(context),
                      icon: const Icon(Icons.logout, size: 16),
                      label: const Text('Sign out'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
