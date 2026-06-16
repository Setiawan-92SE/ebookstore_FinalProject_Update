import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class AboutAppScreen extends StatelessWidget {
  final String role;
  const AboutAppScreen({super.key, required this.role});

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
        title: const Text('Tentang Aplikasi',
            style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xxl),
        children: [
          Center(
            child: Column(children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.inkSurface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: AppColors.goldBright.withOpacity(0.3)),
                ),
                child: const Icon(Icons.auto_stories,
                    color: AppColors.goldBright, size: 44),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Text('E-BookStore',
                  style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text('Versi 1.0.0',
                  style: TextStyle(
                      color: AppColors.textPrimary.withOpacity(0.4), fontSize: 14)),
              const SizedBox(height: 8),
              Text('Platform jual-beli buku digital.',
                  style: TextStyle(
                      color: AppColors.textPrimary.withOpacity(0.5), fontSize: 13),
                  textAlign: TextAlign.center),
            ]),
          ),
          const SizedBox(height: AppSpacing.hero),
          const _SectionHeader('Profil Tim Pengembang Aplikasi Ebookstore'),
          const SizedBox(height: AppSpacing.md),
          _TeamMember('David Mahlon Sarumaha', '24082010126'),
          _TeamMember('Putu Pramudya Pratama', '24082010113'),
          _TeamMember('Ganesha Setiawan', '24082010092'),
          _TeamMember('Choirul Wahyu Adji', '24082010122'),
          const SizedBox(height: AppSpacing.xxl),
          const _SectionHeader('Dosen Pembimbing'),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.inkSurface,
              borderRadius: AppShape.cardRadius,
              border: Border.all(
                  color: AppColors.goldBright.withOpacity(0.1)),
            ),
            child: Row(children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.goldBright.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.school,
                    color: AppColors.goldBright, size: 24),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Iqbal Ramadhani Mukhlis, S.Kom., M.Kom.',
                      style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text('Dosen Pembimbing',
                      style: TextStyle(
                          color: AppColors.textPrimary.withOpacity(0.4),
                          fontSize: 12)),
                ]),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: AppColors.goldBright,
          fontSize: 14,
          fontWeight: FontWeight.w600));
}

class _TeamMember extends StatelessWidget {
  final String name;
  final String nim;
  const _TeamMember(this.name, this.nim);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.inkSurface,
          borderRadius: AppShape.cardRadius,
          border: Border.all(
              color: AppColors.goldBright.withOpacity(0.1)),
        ),
        child: Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.goldBright.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, color: AppColors.goldBright, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name,
                  style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500)),
              const SizedBox(height: 2),
              Text('NIM: $nim',
                  style: TextStyle(
                      color: AppColors.textPrimary.withOpacity(0.4), fontSize: 12)),
            ]),
          ),
        ]),
      ),
    );
  }
}
