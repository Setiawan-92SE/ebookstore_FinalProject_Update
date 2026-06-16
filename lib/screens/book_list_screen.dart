import 'package:flutter/material.dart';
import '../models/book.dart';
import '../viewmodels/book_list_viewmodel.dart';
import 'book_form_screen.dart';
import 'book_detail_screen.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_shape.dart';

/// Layar Daftar Buku — menampilkan seluruh data dari database (Cursor -> ListView)
/// Setara dengan tampilan tabel di slide "Tampilan Utama"
class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final _viewModel = BookListViewModel();
  final _searchCtrl = TextEditingController();

  final List<String> _kategoriFilter = [
    'Semua',
    'Fiksi',
    'Non-Fiksi',
    'Pengembangan Diri',
    'Teknologi',
    'Bisnis',
    'Sains',
    'Sejarah',
    'Agama',
  ];

  @override
  void initState() {
    super.initState();
    _viewModel.loadBooks();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  // --- Navigasi ke form Tambah ---
  Future<void> _tambahBuku() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const BookFormScreen()),
    );
    if (result == true) _viewModel.loadBooks();
  }

  // --- Navigasi ke form Ubah ---
  Future<void> _ubahBuku(Book book) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => BookFormScreen(book: book)),
    );
    if (result == true) _viewModel.loadBooks();
  }

  // --- Hapus cepat via swipe ---
  Future<void> _hapusBuku(Book book) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.inkSurface,
        title: const Text('Hapus Buku', style: TextStyle(color: AppColors.textPrimary)),
        content: Text(
          'Hapus "${book.judul}"?',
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

    if (konfirmasi != true) return;

    await _viewModel.deleteBook(book);
    _showSnackBar('Buku dihapus!', isSuccess: true);
  }

  void _showSnackBar(String msg, {required bool isSuccess}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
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
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              _buildSliverAppBar(),
            ],
            body: LayoutBuilder(
              builder: (context, constraints) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildSearchBar(),
                  _buildKategoriFilter(),
                  Expanded(child: _buildBookList()),
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _tambahBuku,
            backgroundColor: AppColors.goldBright,
            foregroundColor: AppColors.inkDeep,
            icon: const Icon(Icons.add),
            label: const Text(
              'Tambah Buku',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }

  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      backgroundColor: AppColors.inkDeep,
      expandedHeight: 120,
      floating: true,
      snap: true,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Katalog Buku',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontFamily: 'serif',
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1A1500), Color(0xFF0F0F0F)],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        controller: _searchCtrl,
        onChanged: (v) => _viewModel.setSearchKeyword(v),
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: 'Cari judul buku atau penulis...',
          hintStyle: const TextStyle(color: AppColors.textSecondary),
          prefixIcon: const Icon(Icons.search, color: AppColors.goldBright),
          suffixIcon: _searchCtrl.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: AppColors.textSecondary),
                  onPressed: () {
                    _searchCtrl.clear();
                    _viewModel.setSearchKeyword('');
                  },
                )
              : null,
          filled: true,
          fillColor: const Color(0xFF1E1E1E),
          border: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppShape.inputRadius,
            borderSide: const BorderSide(color: AppColors.goldBright),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildKategoriFilter() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _kategoriFilter.length,
        itemBuilder: (context, index) {
          final kategori = _kategoriFilter[index];
          final isSelected = _viewModel.selectedKategori == kategori;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(
                kategori,
                style: TextStyle(
                  color: isSelected ? AppColors.inkDeep : AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (_) => _viewModel.setSelectedKategori(kategori),
              backgroundColor: const Color(0xFF1E1E1E),
              selectedColor: AppColors.goldBright,
              checkmarkColor: AppColors.inkDeep,
              side: BorderSide.none,
            ),
          );
        },
      ),
    );
  }

  Widget _buildBookList() {
    if (_viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.goldBright),
      );
    }

    if (_viewModel.filteredBooks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.menu_book_outlined,
              size: 64,
              color: AppColors.textDisabled,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              _viewModel.books.isEmpty
                  ? 'Belum ada buku.\nTambahkan buku pertama Anda!'
                  : 'Tidak ada hasil untuk pencarian ini.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 15),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _viewModel.loadBooks,
      color: AppColors.goldBright,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        itemCount: _viewModel.filteredBooks.length,
        itemBuilder: (context, index) {
          return _buildBookCard(_viewModel.filteredBooks[index]);
        },
      ),
    );
  }

  Widget _buildBookCard(Book book) {
    return Dismissible(
      key: Key('book_${book.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: AppShape.cardRadius,
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.delete, color: AppColors.textPrimary),
            Text('Hapus', style: TextStyle(color: AppColors.textPrimary, fontSize: 12)),
          ],
        ),
      ),
      confirmDismiss: (_) async {
        await _hapusBuku(book);
        return false;
      },
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BookDetailScreen(book: book, onUpdate: _viewModel.loadBooks),
          ),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.inkSurface,
            borderRadius: AppShape.cardRadius,
            border: Border.all(color: AppColors.textPrimary.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              // Cover placeholder
              Container(
                width: 80,
                height: 110,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _getCoverColors(book.kategori),
                  ),
                ),
                child: Center(
                  child: Text(
                    book.judul.substring(0, 1).toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                ),
              ),
              // Info buku
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.judul,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        book.penulis,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.goldBright.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.goldBright.withOpacity(0.3),
                              ),
                            ),
                            child: Text(
                              book.kategori,
                              style: const TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Rp ${book.harga.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: AppColors.goldBright,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Stok: ${book.stok}',
                        style: TextStyle(
                          color: book.stok > 0 ? AppColors.success : AppColors.error,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Tombol Edit
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: AppColors.textSecondary),
                onPressed: () => _ubahBuku(book),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getCoverColors(String kategori) {
    switch (kategori) {
      case 'Fiksi':
        return [const Color(0xFF1565C0), const Color(0xFF42A5F5)];
      case 'Non-Fiksi':
        return [const Color(0xFF2E7D32), const Color(0xFF66BB6A)];
      case 'Pengembangan Diri':
        return [const Color(0xFFB8973A), const Color(0xFFFFD54F)];
      case 'Teknologi':
        return [const Color(0xFF6A1B9A), const Color(0xFFAB47BC)];
      case 'Bisnis':
        return [const Color(0xFF880E4F), const Color(0xFFEC407A)];
      default:
        return [const Color(0xFF37474F), const Color(0xFF78909C)];
    }
  }
}
