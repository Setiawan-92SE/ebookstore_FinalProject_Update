import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../welcome_screen.dart';
import 'buyer_wishlist_screen.dart';
import 'buyer_orders_screen.dart';
import '../shared/edit_profile_screen.dart';
import '../shared/notifications_screen.dart';
import '../shared/help_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class BuyerProfileScreen extends StatelessWidget {
  final User currentUser;
  const BuyerProfileScreen({super.key, required this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      body: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              children: [
            const Text('Profil',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700)),
            SizedBox(height: AppSpacing.xxl),
            Center(
                child: Column(children: [
              Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.inkSurface,
                      border: Border.all(
                          color: AppColors.goldBright, width: 2.5)),
                  child: const Icon(Icons.person,
                      color: AppColors.goldBright, size: 44)),
              SizedBox(height: AppSpacing.md),
              Text(currentUser.nama,
                  style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(currentUser.email,
                  style: TextStyle(
                      color: AppColors.textPrimary.withOpacity(0.4),
                      fontSize: 13)),
              const SizedBox(height: 10),
              Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                      color: AppColors.goldBright.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color:
                              AppColors.goldBright.withOpacity(0.3))),
                  child: const Text('📚 Buyer',
                      style: TextStyle(
                          color: AppColors.goldBright,
                          fontSize: 12,
                          fontWeight: FontWeight.w600))),
            ])),
            SizedBox(height: AppSpacing.xxl),
            Text('Akun Saya',
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5)),
            const SizedBox(height: 10),
            _Tile(
                icon: Icons.favorite_border,
                label: 'Wish-list',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            BuyerWishlistScreen(currentUser: currentUser)))),
            _Tile(
                icon: Icons.receipt_long_outlined,
                label: 'Riwayat Pesanan',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            BuyerOrdersScreen(currentUser: currentUser)))),
            _Tile(
                icon: Icons.person_outline,
                label: 'Edit Profil',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => EditProfileScreen(
                            currentUser: currentUser)))),
            _Tile(
                icon: Icons.notifications_outlined,
                label: 'Notifikasi',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const NotificationsScreen(role: 'buyer')))),
            const SizedBox(height: 20),
            Text('Lainnya',
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5)),
            const SizedBox(height: 10),
            _Tile(
                icon: Icons.help_outline,
                label: 'Bantuan',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const HelpScreen(role: 'buyer')))),
            _Tile(
                icon: Icons.logout,
                label: 'Keluar',
                iconColor: AppColors.error,
                labelColor: AppColors.error,
                showArrow: false,
                onTap: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                            backgroundColor: AppColors.inkSurface,
                            title: const Text('Konfirmasi',
                                style: TextStyle(color: AppColors.textPrimary)),
                            content: Text('Yakin ingin keluar?',
                                style: TextStyle(color: AppColors.textPrimary.withOpacity(0.6))),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: const Text('Batal',
                                      style: TextStyle(color: AppColors.textSecondary))),
                              ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.error,
                                      foregroundColor: AppColors.textPrimary,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(AppShape.subtle))),
                                  onPressed: () => Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const WelcomeScreen()),
                                      (_) => false),
                                  child: const Text('Keluar')),
                            ]))),
          ])),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor;
  final Color labelColor;
  final bool showArrow;
  const _Tile(
      {required this.icon,
      required this.label,
      required this.onTap,
      this.iconColor = AppColors.goldBright,
      this.labelColor = AppColors.textPrimary,
      this.showArrow = true});

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
          color: AppColors.inkSurface,
          borderRadius: AppShape.inputRadius,
          child: InkWell(
              onTap: onTap,
              borderRadius: AppShape.inputRadius,
              child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 15),
                  decoration: BoxDecoration(
                      borderRadius: AppShape.inputRadius,
                      border: Border.all(
                          color:
                              AppColors.goldBright.withOpacity(0.1))),
                  child: Row(children: [
                    Icon(icon, color: iconColor, size: 20),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                        child: Text(label,
                            style: TextStyle(color: labelColor, fontSize: 15))),
                    if (showArrow)
                      Icon(Icons.arrow_forward_ios,
                          color: AppColors.textPrimary.withOpacity(0.2), size: 14),
                  ])))));
}
