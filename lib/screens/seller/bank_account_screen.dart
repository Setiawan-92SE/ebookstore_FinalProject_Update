import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class BankAccountScreen extends StatelessWidget {
  final User currentUser;
  const BankAccountScreen({super.key, required this.currentUser});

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
        title: const Text('Rekening Bank',
            style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xxl),
        children: [
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.inkSurface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: AppColors.goldBright.withOpacity(0.3)),
              ),
              child: const Icon(Icons.account_balance,
                  color: AppColors.goldBright, size: 40),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _bankCard(
            bankName: 'Bank Central Asia (BCA)',
            accountNumber: '123 456 7890',
            accountName: currentUser.nama,
            icon: Icons.credit_card,
          ),
          const SizedBox(height: AppSpacing.md),
          _bankCard(
            bankName: 'Bank Mandiri',
            accountNumber: '098 765 4321',
            accountName: currentUser.nama,
            icon: Icons.credit_card,
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldBright,
                foregroundColor: AppColors.inkDeep,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: AppShape.buttonRadius),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: const Text('Fitur tambah rekening akan segera hadir'),
                  backgroundColor: AppColors.inkSurface,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: AppShape.inputRadius),
                ));
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Rekening',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bankCard({
    required String bankName,
    required String accountNumber,
    required String accountName,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.inkSurface,
        borderRadius: AppShape.cardRadius,
        border: Border.all(
            color: AppColors.goldBright.withOpacity(0.1)),
      ),
      child: Column(children: [
        Row(children: [
          Icon(icon, color: AppColors.goldBright, size: 24),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(bankName,
                  style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(accountNumber,
                  style: const TextStyle(
                      color: AppColors.goldBright,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5)),
              const SizedBox(height: 4),
              Text('a.n. $accountName',
                  style: TextStyle(
                      color: AppColors.textPrimary.withOpacity(0.45), fontSize: 12)),
            ]),
          ),
          Icon(Icons.check_circle,
              color: AppColors.success.withOpacity(0.6), size: 20),
        ]),
      ]),
    );
  }
}
