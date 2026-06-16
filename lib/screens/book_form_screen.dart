import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/book.dart';
import '../viewmodels/book_form_viewmodel.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_shape.dart';

/// Layar Form Buku — digunakan untuk Tambah & Ubah data
/// Setara dengan tampilan input di slide "Insert Data Baru" & "Ubah Data"
class BookFormScreen extends StatefulWidget {
  final Book? book; // null = mode Tambah, non-null = mode Ubah

  const BookFormScreen({super.key, this.book});

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _viewModel = BookFormViewModel();

  // Controller untuk setiap field (setara EditText di Android)
  late TextEditingController _judulCtrl;
  late TextEditingController _penulisCtrl;
  late TextEditingController _hargaCtrl;
  late TextEditingController _deskripsiCtrl;
  late TextEditingController _stokCtrl;

  String _selectedKategori = 'Fiksi';

  final List<String> _kategoriList = [
    'Fiksi',
    'Non-Fiksi',
    'Pengembangan Diri',
    'Teknologi',
    'Bisnis',
    'Sains',
    'Sejarah',
    'Agama',
  ];

  bool get _isEditMode => widget.book != null;

  @override
  void initState() {
    super.initState();
    // Isi form jika mode Ubah
    _judulCtrl = TextEditingController(text: widget.book?.judul ?? '');
    _penulisCtrl = TextEditingController(text: widget.book?.penulis ?? '');
    _hargaCtrl = TextEditingController(
      text: widget.book?.harga.toStringAsFixed(0) ?? '',
    );
    _deskripsiCtrl = TextEditingController(text: widget.book?.deskripsi ?? '');
    _stokCtrl = TextEditingController(
      text: widget.book?.stok.toString() ?? '0',
    );
    if (widget.book != null) {
      _selectedKategori = widget.book!.kategori;
    }
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    _penulisCtrl.dispose();
    _hargaCtrl.dispose();
    _deskripsiCtrl.dispose();
    _stokCtrl.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  // --- Simpan / Ubah Data ---
  Future<void> _simpanData() async {
    if (!_formKey.currentState!.validate()) return;

    final book = Book(
      id: widget.book?.id,
      judul: _judulCtrl.text.trim(),
      penulis: _penulisCtrl.text.trim(),
      kategori: _selectedKategori,
      harga: double.parse(_hargaCtrl.text.trim()),
      deskripsi: _deskripsiCtrl.text.trim(),
      stok: int.parse(_stokCtrl.text.trim()),
    );

    final success = await _viewModel.saveBook(book, _isEditMode);

    if (!mounted) return;

    if (success) {
      _showSnackBar(
        _isEditMode
            ? 'Buku berhasil diperbarui!'
            : 'Buku berhasil ditambahkan!',
        isSuccess: true,
      );
      Navigator.pop(context, true);
    } else {
      _showSnackBar(
        _viewModel.error ?? 'Gagal menyimpan data.',
        isSuccess: false,
      );
    }
  }

  // --- Hapus Data ---
  Future<void> _hapusData() async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.inkSurface,
        title: const Text('Hapus Buku', style: TextStyle(color: AppColors.textPrimary)),
        content: Text(
          'Yakin ingin menghapus "${widget.book!.judul}"?',
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi != true || !mounted) return;

    final success = await _viewModel.deleteBook(widget.book!.id!);
    if (!mounted) return;
    if (success) {
      _showSnackBar('Buku berhasil dihapus!', isSuccess: true);
      Navigator.pop(context, true);
    } else {
      _showSnackBar(
        _viewModel.error ?? 'Gagal menghapus buku.',
        isSuccess: false,
      );
    }
  }

  void _showSnackBar(String message, {required bool isSuccess}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isSuccess ? AppColors.goldBright : AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppShape.buttonRadius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.inkDeep,
          appBar: AppBar(
            backgroundColor: AppColors.inkDeep,
            foregroundColor: AppColors.textPrimary,
            title: Text(
              _isEditMode ? 'Ubah Buku' : 'Tambah Buku',
              style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (_isEditMode)
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error),
                  onPressed: _viewModel.isLoading ? null : _hapusData,
                  tooltip: 'Hapus Buku',
                ),
            ],
          ),
          body: _viewModel.isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: AppColors.goldBright),
                )
              : SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Judul Buku'),
                        _buildTextField(
                          controller: _judulCtrl,
                          hint: 'Masukkan judul buku',
                          validator: (v) => v!.isEmpty ? 'Judul wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),

                        _buildLabel('Nama Penulis'),
                        _buildTextField(
                          controller: _penulisCtrl,
                          hint: 'Masukkan nama penulis',
                          validator: (v) =>
                              v!.isEmpty ? 'Penulis wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),

                        _buildLabel('Kategori'),
                        _buildDropdown(),
                        const SizedBox(height: 16),

                        _buildLabel('Harga (Rp)'),
                        _buildTextField(
                          controller: _hargaCtrl,
                          hint: 'Contoh: 85000',
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          validator: (v) {
                            if (v!.isEmpty) return 'Harga wajib diisi';
                            if (double.tryParse(v) == null)
                              return 'Harga tidak valid';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        _buildLabel('Stok'),
                        _buildTextField(
                          controller: _stokCtrl,
                          hint: 'Jumlah stok tersedia',
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          validator: (v) => v!.isEmpty ? 'Stok wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),

                        _buildLabel('Deskripsi'),
                        _buildTextField(
                          controller: _deskripsiCtrl,
                          hint: 'Deskripsi singkat buku...',
                          maxLines: 4,
                          validator: (v) =>
                              v!.isEmpty ? 'Deskripsi wajib diisi' : null,
                        ),
                        const SizedBox(height: 32),

                        // Tombol Simpan / Ubah
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _simpanData,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.goldBright,
                              foregroundColor: AppColors.inkDeep,
                              shape: RoundedRectangleBorder(
                                borderRadius: AppShape.inputRadius,
                              ),
                            ),
                            child: Text(
                              _isEditMode ? 'UBAH' : 'SIMPAN',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Tombol Batal
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context, false),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textPrimary,
                              side: const BorderSide(color: AppColors.textSecondary),
                              shape: RoundedRectangleBorder(
                                borderRadius: AppShape.inputRadius,
                              ),
                            ),
                            child: const Text(
                              'BATAL',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.goldBright,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        filled: true,
        fillColor: const Color(0xFF1E1E1E),
        border: OutlineInputBorder(
          borderRadius: AppShape.inputRadius,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppShape.inputRadius,
          borderSide: const BorderSide(color: AppColors.goldBright, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppShape.inputRadius,
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: AppShape.inputRadius,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedKategori,
          isExpanded: true,
          dropdownColor: const Color(0xFF1E1E1E),
          style: const TextStyle(color: AppColors.textPrimary),
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.goldBright),
          items: _kategoriList
              .map((k) => DropdownMenuItem(value: k, child: Text(k)))
              .toList(),
          onChanged: (value) {
            if (value != null) setState(() => _selectedKategori = value);
          },
        ),
      ),
    );
  }
}
