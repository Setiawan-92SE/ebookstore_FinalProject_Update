import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../models/user.dart';
import '../../viewmodels/buyer/buyer_book_detail_viewmodel.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class BuyerBookDetailScreen extends StatefulWidget {
  final Book book;
  final User currentUser;
  const BuyerBookDetailScreen(
      {super.key, required this.book, required this.currentUser});

  @override
  State<BuyerBookDetailScreen> createState() => _BuyerBookDetailScreenState();
}

class _BuyerBookDetailScreenState extends State<BuyerBookDetailScreen> {
  final _viewModel = BuyerBookDetailViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.addListener(_onChanged);
    _viewModel.checkState(widget.currentUser.id!, widget.book);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onChanged);
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _toggleWish() async {
    if (widget.book.id == null) return;
    await _viewModel.toggleWishlist(widget.currentUser.id!, widget.book.id!);
  }

  Future<void> _addToCart() async {
    if (widget.book.id == null) return;
    await _viewModel.addToCart(widget.currentUser.id!, widget.book.id!);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Ditambahkan ke keranjang!'),
        backgroundColor: AppColors.goldBright,
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: AppShape.inputRadius)));
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.book;
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            icon:
                const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
            onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(
              icon: Icon(_viewModel.inWish ? Icons.favorite : Icons.favorite_border,
                  color: _viewModel.inWish ? AppColors.error : AppColors.goldBright),
              onPressed: _toggleWish)
        ],
      ),
      body: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              children: [
            Center(
                child: Container(
                    width: 160,
                    height: 200,
                    decoration: BoxDecoration(
                        color: AppColors.goldBright.withOpacity(0.1),
                        borderRadius: AppShape.inputRadius,
                        border: Border.all(
                            color: AppColors.goldBright
                                .withOpacity(0.2))),
                    child: const Icon(Icons.menu_book,
                        color: AppColors.goldBright, size: 80))),
            SizedBox(height: AppSpacing.xl),
            Text(b.judul,
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w700),
                textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(b.penulis,
                style: TextStyle(
                    color: AppColors.textPrimary.withOpacity(0.5), fontSize: 15),
                textAlign: TextAlign.center),
            SizedBox(height: AppSpacing.md),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _InfoChip(label: b.kategori, icon: Icons.label_outline),
              SizedBox(width: AppSpacing.sm),
              _InfoChip(
                  label: 'Stok: ${b.stok}', icon: Icons.inventory_2_outlined),
            ]),
            SizedBox(height: AppSpacing.xl),
            Container(
                padding: EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                    color: AppColors.inkSurface,
                    borderRadius: AppShape.inputRadius,
                    border: Border.all(
                        color:
                            AppColors.goldBright.withOpacity(0.12))),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Deskripsi',
                          style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w600)),
                      SizedBox(height: AppSpacing.sm),
                      Text(b.deskripsi,
                          style: TextStyle(
                              color: AppColors.textPrimary.withOpacity(0.6),
                              fontSize: 14,
                              height: 1.6)),
                    ])),
            SizedBox(height: AppSpacing.xl),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton(
                  onPressed: () {
                    if (_viewModel.qty > 1) _viewModel.setQty(_viewModel.qty - 1);
                  },
                  icon: const Icon(Icons.remove_circle_outline,
                      color: AppColors.goldBright, size: 28)),
              Container(
                  width: 48,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                      color: AppColors.inkSurface,
                      borderRadius: BorderRadius.circular(AppShape.subtle)),
                  child: Text('${_viewModel.qty}',
                      style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center)),
              IconButton(
                  onPressed: () {
                    if (_viewModel.qty < b.stok) _viewModel.setQty(_viewModel.qty + 1);
                  },
                  icon: const Icon(Icons.add_circle_outline,
                      color: AppColors.goldBright, size: 28)),
            ]),
            SizedBox(height: AppSpacing.sm),
            Text('Total: Rp ${_fmt((b.harga * _viewModel.qty).toInt())}',
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700),
                textAlign: TextAlign.center),
            SizedBox(height: AppSpacing.xl),
            ElevatedButton.icon(
                onPressed: _viewModel.inCart ? null : _addToCart,
                icon: Icon(_viewModel.inCart ? Icons.check : Icons.shopping_cart_outlined,
                    size: 20),
                label: Text(
                    _viewModel.inCart ? 'Sudah di Keranjang' : 'Tambah ke Keranjang'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: _viewModel.inCart
                        ? AppColors.success
                        : AppColors.goldBright,
                    foregroundColor: _viewModel.inCart ? AppColors.textPrimary : AppColors.inkDeep,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                        borderRadius: AppShape.buttonRadius),
                    elevation: 0)),
          ])),
    );
  }

  String _fmt(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
      b.write(s[i]);
    }
    return b.toString();
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _InfoChip({required this.label, required this.icon});
  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
          color: AppColors.goldBright.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: AppColors.goldBright.withOpacity(0.25))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: AppColors.goldBright, size: 14),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(color: AppColors.goldBright, fontSize: 12)),
      ]));
}
