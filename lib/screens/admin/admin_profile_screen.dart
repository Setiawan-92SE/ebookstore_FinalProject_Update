import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';
import '../../models/user.dart';
import '../welcome_screen.dart';
import '../shared/edit_profile_screen.dart';
import '../shared/change_password_screen.dart';
import '../shared/notifications_screen.dart';
import '../shared/help_screen.dart';
import '../shared/about_app_screen.dart';

/// AdminProfileScreen — Profil Admin
/// Path: lib/screens/admin/admin_profile_screen.dart
class AdminProfileScreen extends StatelessWidget {
  final User currentUser;
  const AdminProfileScreen({super.key, required this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.xxl, AppSpacing.xxl, AppSpacing.xxl, 40),
          children: [
            const Text('Profil Admin',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: AppSpacing.xxl),

            // Avatar
            Center(
                child: Column(children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.inkSurface,
                  border:
                      Border.all(color: AppColors.goldBright, width: 2.5),
                ),
                child: const Icon(Icons.admin_panel_settings,
                    color: AppColors.goldBright, size: 44),
              ),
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
                      color: AppColors.goldBright.withOpacity(0.35)),
                ),
                child: const Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.verified_user, color: AppColors.goldBright, size: 14),
                  SizedBox(width: 6),
                  Text('Super Administrator',
                      style: TextStyle(
                          color: AppColors.goldBright,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ]),
              ),
            ])),
            const SizedBox(height: AppSpacing.xxl),

            // Info
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.inkSurface,
                borderRadius: AppShape.inputRadius,
                border: Border.all(
                    color: AppColors.goldBright.withOpacity(0.12)),
              ),
              child: Column(children: [
                _InfoRow(
                    icon: Icons.person_outline,
                    label: 'Nama',
                    value: currentUser.nama),
                const _Divider(),
                _InfoRow(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: currentUser.email),
                const _Divider(),
                _InfoRow(
                    icon: Icons.phone_outlined,
                    label: 'No. HP',
                    value: currentUser.phone),
                const _Divider(),
                _InfoRow(
                    icon: Icons.shield_outlined,
                    label: 'Role',
                    value: 'Administrator'),
              ]),
            ),
            const SizedBox(height: AppSpacing.xl),

            const _MenuHeader('Pengaturan'),
            const SizedBox(height: AppSpacing.sm),
            _MenuTile(
                icon: Icons.person_outline,
                label: 'Edit Profil',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => EditProfileScreen(
                            currentUser: currentUser)))),
            _MenuTile(
                icon: Icons.lock_outline,
                label: 'Ubah Password',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => ChangePasswordScreen(
                            currentUser: currentUser)))),
            _MenuTile(
                icon: Icons.notifications_outlined,
                label: 'Notifikasi',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const NotificationsScreen(role: 'admin')))),
            const SizedBox(height: AppSpacing.xl),

            const _MenuHeader('Lainnya'),
            const SizedBox(height: AppSpacing.sm),
            _MenuTile(
                icon: Icons.help_outline,
                label: 'Bantuan',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const HelpScreen(role: 'admin')))),
            _MenuTile(
                icon: Icons.info_outline,
                label: 'Tentang Aplikasi',
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const AboutAppScreen(role: 'admin')))),
            const SizedBox(height: AppSpacing.sm),
            _MenuTile(
              icon: Icons.logout,
              label: 'Keluar',
              iconColor: AppColors.error,
              labelColor: AppColors.error,
              showArrow: false,
              onTap: () => _confirmLogout(context),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext ctx) => showDialog(
      context: ctx,
      builder: (dCtx) => AlertDialog(
            backgroundColor: AppColors.inkSurface,
            title: const Text('Konfirmasi Logout',
                style: TextStyle(color: AppColors.textPrimary)),
            content: Text('Yakin ingin keluar dari akun Admin?',
                style: TextStyle(color: AppColors.textPrimary.withOpacity(0.6))),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(dCtx),
                  child: const Text('Batal',
                      style: TextStyle(color: AppColors.textSecondary))),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error,
                      foregroundColor: AppColors.textPrimary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: AppShape.buttonRadius)),
                  onPressed: () => Navigator.pushAndRemoveUntil(
                      ctx,
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (_) => false),
                  child: const Text('Keluar')),
            ],
          ));
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});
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

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) =>
      Divider(color: AppColors.textPrimary.withOpacity(0.06), height: 1);
}

class _MenuHeader extends StatelessWidget {
  final String text;
  const _MenuHeader(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: TextStyle(
          color: AppColors.textPrimary.withOpacity(0.6),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5));
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor;
  final Color labelColor;
  final bool showArrow;
  const _MenuTile(
      {required this.icon,
      required this.label,
      required this.onTap,
      this.iconColor = AppColors.goldBright,
      this.labelColor = AppColors.textPrimary,
      this.showArrow = true});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
          color: AppColors.inkSurface,
          borderRadius: AppShape.inputRadius,
          child: InkWell(
              onTap: onTap,
              borderRadius: AppShape.inputRadius,
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 15),
                  decoration: BoxDecoration(
                      borderRadius: AppShape.inputRadius,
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
