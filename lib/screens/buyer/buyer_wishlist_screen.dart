import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../viewmodels/buyer/buyer_wishlist_viewmodel.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class BuyerWishlistScreen extends StatefulWidget {
  final User currentUser;
  const BuyerWishlistScreen({super.key, required this.currentUser});
  @override
  State<BuyerWishlistScreen> createState() => _BuyerWishlistScreenState();
}

class _BuyerWishlistScreenState extends State<BuyerWishlistScreen> {
  final _viewModel = BuyerWishlistViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.addListener(_onChanged);
    _viewModel.load(widget.currentUser.id!);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios,
                  color: AppColors.textPrimary, size: 20),
              onPressed: () => Navigator.pop(context)),
          title: const Text('Wish-list',
              style:
                  TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600))),
      body: _viewModel.loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.goldBright))
          : _viewModel.books.isEmpty
              ? Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.favorite_border,
                      color: AppColors.textDisabled, size: 72),
                  SizedBox(height: AppSpacing.lg),
                  const Text('Wish-list kosong',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                ]))
              : ListView.separated(
                  padding: EdgeInsets.all(AppSpacing.xxl),
                  itemCount: _viewModel.books.length,
                  separatorBuilder: (_, __) => SizedBox(height: AppSpacing.md),
                  itemBuilder: (ctx, i) {
                    final b = _viewModel.books[i];
                    return Container(
                        padding: EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                            color: AppColors.inkSurface,
                            borderRadius: AppShape.inputRadius,
                            border: Border.all(
                                color: AppColors.goldBright
                                    .withOpacity(0.12))),
                        child: Row(children: [
                          Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                  color: AppColors.goldBright
                                      .withOpacity(0.1),
                                  borderRadius: AppShape.inputRadius),
                              child: const Icon(Icons.menu_book_outlined,
                                  color: AppColors.goldBright, size: 26)),
                          SizedBox(width: AppSpacing.md),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Text(b.judul,
                                    style: const TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis),
                                Text(b.penulis,
                                    style: TextStyle(
                                        color:
                                            AppColors.textPrimary.withOpacity(0.4),
                                        fontSize: 12)),
                                const SizedBox(height: 4),
                                Text('Rp ${_fmt(b.harga.toInt())}',
                                    style: const TextStyle(
                                        color: AppColors.goldBright,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600)),
                              ])),
                          IconButton(
                              icon: const Icon(Icons.favorite,
                                  color: AppColors.error, size: 22),
                              onPressed: () async {
                                await _viewModel.remove(
                                    widget.currentUser.id!, b.id!);
                              }),
                        ]));
                  }),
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
