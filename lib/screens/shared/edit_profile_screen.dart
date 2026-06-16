import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../repositories/user_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class EditProfileScreen extends StatefulWidget {
  final User currentUser;
  const EditProfileScreen({super.key, required this.currentUser});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  final _repo = UserRepository();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.currentUser.nama);
    _emailController = TextEditingController(text: widget.currentUser.email);
    _phoneController = TextEditingController(text: widget.currentUser.phone);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    final updated = widget.currentUser.copyWith(
      nama: _namaController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
    );
    await _repo.updateUser(updated);
    if (!mounted) return;
    setState(() => _isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('Profil berhasil diperbarui'),
      backgroundColor: AppColors.inkSurface,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: AppShape.inputRadius),
    ));
    Navigator.pop(context, updated);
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
        title: const Text('Edit Profil',
            style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.xxl),
        child: Form(
          key: _formKey,
          child: Column(children: [
            _buildField('Nama Lengkap', Icons.person_outline, _namaController,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Nama tidak boleh kosong' : null),
            const SizedBox(height: AppSpacing.lg),
            _buildField('Email', Icons.email_outlined, _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Email tidak boleh kosong' : null),
            const SizedBox(height: AppSpacing.lg),
            _buildField('No. HP', Icons.phone_outlined, _phoneController,
                keyboardType: TextInputType.phone,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'No. HP tidak boleh kosong' : null),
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
      {TextInputType? keyboardType, String? Function(String?)? validator}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: TextStyle(
              color: AppColors.textPrimary.withOpacity(0.6),
              fontSize: 13,
              fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      TextFormField(
        controller: ctrl,
        keyboardType: keyboardType,
        validator: validator,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.goldBright, size: 20),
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
