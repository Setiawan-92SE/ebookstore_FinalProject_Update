import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../welcome_screen.dart';
import '../shared/edit_profile_screen.dart';
import '../shared/notifications_screen.dart';
import '../shared/help_screen.dart';
import '../shared/about_app_screen.dart';
import 'store_info_screen.dart';
import 'bank_account_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

/// SellerProfileScreen — Profil Seller
/// Path: lib/screens/seller/seller_profile_screen.dart
class SellerProfileScreen extends StatelessWidget {
  final User currentUser;
  const SellerProfileScreen({super.key, required this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      body: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xxl, AppSpacing.xxl, AppSpacing.xxl, 40),
              children: [
            const Text('Profil',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: AppSpacing.xxl),
            // Avatar
            Center(
                child: Column(children: [
              Stack(children: [
                Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.inkSurface,
                        border: Border.all(
                            color: AppColors.goldBright, width: 2.5)),
                    child: const Icon(Icons.storefront,
                        color: AppColors.goldBright, size: 44)),
                Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                            color: AppColors.goldBright,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppColors.inkDeep, width: 2)),
                        child: const Icon(Icons.edit,
                            color: AppColors.inkDeep, size: 13))),
              ]),
              const SizedBox(height: AppSpacing.md),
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
              const SizedBox(height: AppSpacing.sm),
              Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                      color: AppColors.goldBright.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color:
                              AppColors.goldBright.withOpacity(0.3))),
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.storefront_outlined,
                        color: AppColors.goldBright, size: 14),
                    SizedBox(width: 6),
                    Text('Seller Terverifikasi',
                        style: TextStyle(
                            color: AppColors.goldBright,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ])),
            ])),
            const SizedBox(height: AppSpacing.xxl),
            // Info card
            Container(
                padding: EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                    color: AppColors.inkSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color:
                            AppColors.goldBright.withOpacity(0.12))),
                child: Column(children: [
                  _InfoRow(Icons.person_outline, 'Nama', currentUser.nama),
                  _Div(),
                  _InfoRow(Icons.email_outlined, 'Email', currentUser.email),
                  _Div(),
                  _InfoRow(Icons.phone_outlined, 'No. HP', currentUser.phone),
                  _Div(),
                  _InfoRow(Icons.storefront_outlined, 'Role', 'Seller'),
                ])),
            const SizedBox(height: AppSpacing.xxl),
            const _Lbl('Pengaturan Toko'),
            const SizedBox(height: AppSpacing.sm),
            _Tile(
                icon: Icons.person_outline,
                label: 'Edit Profil',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => EditProfileScreen(
                            currentUser: currentUser)))),
            _Tile(
                icon: Icons.storefront_outlined,
                label: 'Informasi Toko',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => StoreInfoScreen(
                            currentUser: currentUser)))),
            _Tile(
                icon: Icons.account_balance_outlined,
                label: 'Rekening Bank',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => BankAccountScreen(
                            currentUser: currentUser)))),
            _Tile(
                icon: Icons.notifications_outlined,
                label: 'Notifikasi',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const NotificationsScreen(
                            role: 'seller')))),
            const SizedBox(height: AppSpacing.xl),
            const _Lbl('Lainnya'),
            const SizedBox(height: AppSpacing.sm),
            _Tile(
                icon: Icons.help_outline,
                label: 'Bantuan',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const HelpScreen(role: 'seller')))),
            _Tile(
                icon: Icons.info_outline,
                label: 'Tentang Aplikasi',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const AboutAppScreen(role: 'seller')))),
            const SizedBox(height: 8),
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
                            content: const Text('Yakin ingin keluar?',
                                style: TextStyle(color: AppColors.textPrimary)),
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
                                              AppShape.buttonRadius)),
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow(this.icon, this.label, this.value);
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(children: [
        Icon(icon, color: AppColors.goldBright, size: 18),
        const SizedBox(width: AppSpacing.md),
        Text(label,
            style: TextStyle(
                color: AppColors.textPrimary.withOpacity(0.45), fontSize: 13)),
        const Spacer(),
        Text(value,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w500)),
      ]));
}

class _Div extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Divider(color: AppColors.textPrimary.withOpacity(0.06), height: 1);
}

class _Lbl extends StatelessWidget {
  final String text;
  const _Lbl(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5));
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor, labelColor;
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
          borderRadius: AppShape.cardRadius,
          child: InkWell(
              onTap: onTap,
              borderRadius: AppShape.cardRadius,
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 15),
                  decoration: BoxDecoration(
                      borderRadius: AppShape.cardRadius,
                      border: Border.all(
                          color:
                              AppColors.goldBright.withOpacity(0.1))),
                  child: Row(children: [
                    Icon(icon, color: iconColor, size: 20),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                        child: Text(label,
                            style: TextStyle(color: labelColor, fontSize: 15))),
                    if (showArrow)
                      Icon(Icons.arrow_forward_ios,
                          color: AppColors.textPrimary.withOpacity(0.2), size: 14),
                  ])))));
}
