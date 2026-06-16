import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../viewmodels/buyer/buyer_cart_viewmodel.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

class BuyerCartScreen extends StatefulWidget {
  final User currentUser;
  const BuyerCartScreen({super.key, required this.currentUser});
  @override
  State<BuyerCartScreen> createState() => _BuyerCartScreenState();
}

class _BuyerCartScreenState extends State<BuyerCartScreen> {
  final _viewModel = BuyerCartViewModel();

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

  Future<void> _checkout() async {
    final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
              backgroundColor: AppColors.inkSurface,
              title: const Text('Konfirmasi Checkout',
                  style: TextStyle(color: AppColors.textPrimary)),
              content: Text(
                  'Anda akan checkout semua item di keranjang. Lanjutkan?',
                  style: TextStyle(color: AppColors.textPrimary.withOpacity(0.6))),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: const Text('Batal',
                        style: TextStyle(color: AppColors.textSecondary))),
                ElevatedButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.goldBright,
                        foregroundColor: AppColors.inkDeep,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppShape.subtle))),
                    child: const Text('Checkout')),
              ],
            ));
    if (ok != true) return;
    await _viewModel.checkout(widget.currentUser.id!);
    if (!mounted) return;
    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
              backgroundColor: AppColors.inkSurface,
              title: const Text('Pesanan Berhasil!',
                  style: TextStyle(color: AppColors.textPrimary)),
              content: Text(
                  'Pesanan Anda telah dibuat.\nTunggu konfirmasi seller untuk melanjutkan pembayaran.',
                  style: TextStyle(color: AppColors.textPrimary.withOpacity(0.6))),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('OK',
                        style: TextStyle(color: AppColors.goldBright)))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      body: SafeArea(
          child: Column(children: [
        Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
            child: Row(children: [
              const Text('Keranjang',
                  style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              if (_viewModel.items.isNotEmpty)
                TextButton(
                    onPressed: () async {
                      await _viewModel.clearCart(widget.currentUser.id!);
                    },
                    child: const Text('Kosongkan',
                        style: TextStyle(color: AppColors.error, fontSize: 13))),
            ])),
        Expanded(
            child: _viewModel.loading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.goldBright))
                : _viewModel.items.isEmpty
                    ? _EmptyCart()
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                        itemCount: _viewModel.items.length,
                        separatorBuilder: (_, __) => SizedBox(height: AppSpacing.md),
                        itemBuilder: (ctx, i) => _CartTile(
                            item: _viewModel.items[i],
                            userId: widget.currentUser.id!,
                            viewModel: _viewModel))),
      ])),
      bottomNavigationBar: _viewModel.items.isNotEmpty
          ? Container(
              padding: EdgeInsets.fromLTRB(24, 16, 24, MediaQuery.of(context).padding.bottom + 24),
              decoration: BoxDecoration(
                  color: AppColors.inkDeep,
                  border: Border(
                      top: BorderSide(
                          color: AppColors.goldBright
                              .withOpacity(0.15)))),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${_viewModel.items.length} item',
                          style: TextStyle(
                              color: AppColors.textPrimary.withOpacity(0.5),
                              fontSize: 14)),
                      Text('Rp ${_fmtD(_viewModel.total)}',
                          style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w700)),
                    ]),
                SizedBox(height: AppSpacing.md),
                SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                        onPressed: _checkout,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.goldBright,
                            foregroundColor: AppColors.inkDeep,
                            shape: RoundedRectangleBorder(
                                borderRadius: AppShape.buttonRadius),
                            elevation: 0),
                        child: const Text('Checkout',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)))),
              ]),
            )
          : null,
    );
  }

  String _fmtD(double v) => _fmt(v.toInt());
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

class _EmptyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.shopping_cart_outlined,
            color: AppColors.textDisabled, size: 72),
        SizedBox(height: AppSpacing.lg),
        const Text('Keranjang kosong',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
        SizedBox(height: AppSpacing.sm),
        Text('Tambahkan buku dari Katalog',
            style: TextStyle(
                color: AppColors.textPrimary.withOpacity(0.25), fontSize: 13)),
      ]));
}

class _CartTile extends StatelessWidget {
  final Map<String, dynamic> item;
  final int userId;
  final BuyerCartViewModel viewModel;
  const _CartTile(
      {required this.item,
      required this.userId,
      required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final qty = item['cart_qty'] as int;
    final harga = (item['harga'] as num).toDouble();
    return Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
            color: AppColors.inkSurface,
            borderRadius: AppShape.inputRadius,
            border: Border.all(
                color: AppColors.goldBright.withOpacity(0.12))),
        child: Row(children: [
          Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                  color: AppColors.goldBright.withOpacity(0.1),
                  borderRadius: AppShape.inputRadius),
              child: const Icon(Icons.menu_book_outlined,
                  color: AppColors.goldBright, size: 26)),
          SizedBox(width: AppSpacing.md),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(item['judul'] ?? '',
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text('Rp ${_fmt(harga.toInt())}',
                    style: const TextStyle(
                        color: AppColors.goldBright,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(children: [
                  _QtyBtn(
                      icon: Icons.remove,
                      onTap: () async {
                        await viewModel.updateQty(
                            userId, item['id'] as int, qty - 1);
                      }),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('$qty',
                          style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w700))),
                  _QtyBtn(
                      icon: Icons.add,
                      onTap: () async {
                        await viewModel.updateQty(
                            userId, item['id'] as int, qty + 1);
                      }),
                  const Spacer(),
                  IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: AppColors.error, size: 20),
                      onPressed: () async {
                        await viewModel.removeItem(
                            userId, item['id'] as int);
                      }),
                ]),
              ])),
        ]));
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

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
              color: AppColors.goldBright.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6)),
          child: Icon(icon, color: AppColors.goldBright, size: 16)));
}
