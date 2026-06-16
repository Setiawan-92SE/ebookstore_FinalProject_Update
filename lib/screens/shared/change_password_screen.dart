import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../repositories/user_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class ChangePasswordScreen extends StatefulWidget {
  final User currentUser;
  const ChangePasswordScreen({super.key, required this.currentUser});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordCtrl = TextEditingController();
  final _newPasswordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();
  final _repo = UserRepository();
  bool _isLoading = false;
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _oldPasswordCtrl.dispose();
    _newPasswordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_oldPasswordCtrl.text != widget.currentUser.password) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Password lama salah'),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppShape.inputRadius),
      ));
      return;
    }
    setState(() => _isLoading = true);
    final updated = widget.currentUser.copyWith(
      password: _newPasswordCtrl.text,
    );
    await _repo.updateUser(updated);
    if (!mounted) return;
    setState(() => _isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('Password berhasil diubah'),
      backgroundColor: AppColors.inkSurface,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: AppShape.inputRadius),
    ));
    Navigator.pop(context);
  }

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
        title: const Text('Ubah Password',
            style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.xxl),
        child: Form(
          key: _formKey,
          child: Column(children: [
            _buildField('Password Lama', Icons.lock_outline, _oldPasswordCtrl,
                obscure: _obscureOld,
                toggle: () => setState(() => _obscureOld = !_obscureOld),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Masukkan password lama' : null),
            const SizedBox(height: AppSpacing.lg),
            _buildField('Password Baru', Icons.lock_outline, _newPasswordCtrl,
                obscure: _obscureNew,
                toggle: () => setState(() => _obscureNew = !_obscureNew),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Masukkan password baru';
                  if (v.length < 6) return 'Minimal 6 karakter';
                  return null;
                }),
            const SizedBox(height: AppSpacing.lg),
            _buildField('Konfirmasi Password Baru', Icons.lock_outline,
                _confirmPasswordCtrl,
                obscure: _obscureConfirm,
                toggle: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
                validator: (v) {
                  if (v != _newPasswordCtrl.text) return 'Password tidak cocok';
                  return null;
                }),
            const SizedBox(height: AppSpacing.hero),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.goldBright,
                  foregroundColor: AppColors.inkDeep,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: AppShape.buttonRadius),
                ),
                onPressed: _isLoading ? null : _save,
                child: _isLoading
                    ? const SizedBox(
                        width: 20, height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.inkDeep))
                    : const Text('Simpan',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildField(String label, IconData icon, TextEditingController ctrl,
      {bool obscure = false, VoidCallback? toggle, String? Function(String?)? validator}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: TextStyle(
              color: AppColors.textPrimary.withOpacity(0.6),
              fontSize: 13,
              fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      TextFormField(
        controller: ctrl,
        obscureText: obscure,
        validator: validator,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.goldBright, size: 20),
          suffixIcon: toggle != null
              ? IconButton(
                  icon: Icon(obscure ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.textSecondary, size: 20),
                  onPressed: toggle)
              : null,
          filled: true,
          fillColor: AppColors.inkSurface,
          border: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide:
                BorderSide(color: AppColors.goldBright.withOpacity(0.1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide:
                BorderSide(color: AppColors.goldBright.withOpacity(0.1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: const BorderSide(color: AppColors.goldBright),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: const BorderSide(color: AppColors.error),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    ]);
  }
}
