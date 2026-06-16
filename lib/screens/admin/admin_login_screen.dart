import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';
import '../../viewmodels/admin/admin_login_viewmodel.dart';
import 'admin_main_screen.dart';

/// AdminLoginScreen — Login Admin terhubung SQLite
/// Path: lib/screens/admin/admin_login_screen.dart
class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _viewModel = AdminLoginViewModel();
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final success =
        await _viewModel.login(_emailCtrl.text.trim(), _passCtrl.text);

    if (success && mounted) {
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => AdminMainScreen(currentUser: _viewModel.user!)),
          (r) => false);
    } else if (_viewModel.error != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(_viewModel.error!),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppShape.inputRadius),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(28, 0, 28, MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: AppSpacing.lg),
            // Icon
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.goldBright.withOpacity(0.12),
                borderRadius: AppShape.inputRadius,
                border: Border.all(
                    color: AppColors.goldBright.withOpacity(0.3)),
              ),
              child: const Icon(Icons.admin_panel_settings,
                  color: AppColors.goldBright, size: 30),
            ),
            const SizedBox(height: AppSpacing.xl),
            const Text('Admin Login',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w700)),
            SizedBox(height: AppSpacing.sm),
            Text('Kelola seluruh platform E-BookStore.',
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.45), fontSize: 14)),
            SizedBox(height: AppSpacing.lg),
            // Demo hint
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.goldBright.withOpacity(0.08),
                borderRadius: AppShape.inputRadius,
                border: Border.all(
                    color: AppColors.goldBright.withOpacity(0.25)),
              ),
              child: const Row(children: [
                Icon(Icons.info_outline, color: AppColors.goldBright, size: 16),
                SizedBox(width: AppSpacing.sm),
                Text('Demo: admin@demo.com  /  admin123',
                    style: TextStyle(color: AppColors.goldBright, fontSize: 12)),
              ]),
            ),
            const SizedBox(height: AppSpacing.xxl),
            // Form
            Form(
              key: _formKey,
              child: Column(children: [
                // Email
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
                  validator: (v) => v == null || !v.contains('@')
                      ? 'Email tidak valid'
                      : null,
                  decoration: _fieldDec('Email', Icons.email_outlined),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Password
                TextFormField(
                  controller: _passCtrl,
                  obscureText: _obscure,
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
                  validator: (v) =>
                      v == null || v.length < 6 ? 'Min. 6 karakter' : null,
                  decoration: _fieldDec('Password', Icons.lock_outline,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      )),
                ),
                const SizedBox(height: AppSpacing.xxl),
                // Submit
                ListenableBuilder(
                  listenable: _viewModel,
                  builder: (context, _) => SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _viewModel.loading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.goldBright,
                        foregroundColor: AppColors.inkDeep,
                        disabledBackgroundColor:
                            AppColors.goldBright.withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                            borderRadius: AppShape.inputRadius),
                        elevation: 0,
                      ),
                      child: _viewModel.loading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                  color: AppColors.inkDeep, strokeWidth: 2.5))
                          : const Text('Masuk',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  InputDecoration _fieldDec(String label, IconData icon, {Widget? suffix}) =>
      InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
            color: AppColors.textPrimary.withOpacity(0.45), fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 20),
        suffixIcon: suffix,
        filled: true,
        fillColor: AppColors.inkSurface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
        enabledBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: BorderSide(
                color: AppColors.goldBright.withOpacity(0.2))),
        focusedBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: const BorderSide(color: AppColors.goldBright, width: 1.5)),
        errorBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: BorderSide(color: AppColors.error)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: BorderSide(color: AppColors.error, width: 1.5)),
      );
}
