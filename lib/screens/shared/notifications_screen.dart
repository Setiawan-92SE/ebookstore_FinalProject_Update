import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class NotificationsScreen extends StatelessWidget {
  final String role;
  const NotificationsScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      appBar: AppBar(
        backgroundColor: AppColors.inkDeep,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Notifikasi',
            style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_none,
                color: AppColors.textPrimary.withOpacity(0.15), size: 72),
            const SizedBox(height: AppSpacing.lg),
            Text('Belum ada notifikasi',
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.3), fontSize: 16)),
            const SizedBox(height: 4),
            Text('Notifikasi akan muncul di sini',
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.2), fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
