import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class StoreInfoScreen extends StatelessWidget {
  final User currentUser;
  const StoreInfoScreen({super.key, required this.currentUser});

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
        title: const Text('Informasi Toko',
            style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xxl),
        children: [
          Center(
            child: Column(children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.inkSurface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                      color: AppColors.goldBright.withOpacity(0.3)),
                ),
                child: const Icon(Icons.storefront,
                    color: AppColors.goldBright, size: 48),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(currentUser.nama,
                  style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(currentUser.email,
                  style: TextStyle(
                      color: AppColors.textPrimary.withOpacity(0.4), fontSize: 13)),
            ]),
          ),
          const SizedBox(height: AppSpacing.hero),
          _infoCard(
            icon: Icons.store_outlined,
            title: 'Nama Toko',
            value: 'Toko ${currentUser.nama}',
          ),
          const SizedBox(height: AppSpacing.md),
          _infoCard(
            icon: Icons.description_outlined,
            title: 'Deskripsi Toko',
            value: 'Toko buku digital terpercaya. Menyediakan berbagai macam buku berkualitas.',
          ),
          const SizedBox(height: AppSpacing.md),
          _infoCard(
            icon: Icons.location_on_outlined,
            title: 'Alamat Toko',
            value: 'Belum diatur',
          ),
          const SizedBox(height: AppSpacing.md),
          _infoCard(
            icon: Icons.schedule_outlined,
            title: 'Jam Operasional',
            value: 'Senin - Jumat, 08:00 - 17:00',
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.inkSurface,
        borderRadius: AppShape.cardRadius,
        border: Border.all(
            color: AppColors.goldBright.withOpacity(0.1)),
      ),
      child: Row(children: [
        Icon(icon, color: AppColors.goldBright, size: 22),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.45), fontSize: 12)),
            const SizedBox(height: 4),
            Text(value,
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500)),
          ]),
        ),
      ]),
    );
  }
}
