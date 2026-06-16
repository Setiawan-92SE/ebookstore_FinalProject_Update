import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/user.dart';
import 'seller_book_list_screen.dart';
import 'seller_orders_screen.dart';
import 'seller_revenue_screen.dart';
import 'seller_profile_screen.dart';
import 'seller_auth_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_shape.dart';

/// SellerMainScreen — Shell utama Seller dengan 4 tab NavigationBar
/// Path: lib/screens/seller/seller_main_screen.dart
class SellerMainScreen extends StatefulWidget {
  final User currentUser;
  const SellerMainScreen({super.key, required this.currentUser});

  @override
  State<SellerMainScreen> createState() => _SellerMainScreenState();
}

class _SellerMainScreenState extends State<SellerMainScreen> {
  int _idx = 0;
  int _ordersRefreshKey = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _buildScreens();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
  }

  void _buildScreens() {
    _screens = [
      SellerBookListScreen(currentUser: widget.currentUser),
      SellerOrdersScreen(
          key: ValueKey('orders_$_ordersRefreshKey'),
          currentUser: widget.currentUser),
      SellerRevenueScreen(currentUser: widget.currentUser),
      SellerProfileScreen(currentUser: widget.currentUser),
    ];
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.inkSurface,
        title: const Text('Konfirmasi Logout',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 16)),
        content: const Text('Apakah Anda yakin ingin keluar?',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const SellerAuthScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.textPrimary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: AppShape.buttonRadius),
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.inkDeep,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.goldBright.withOpacity(0.12),
              borderRadius: AppShape.inputRadius,
            ),
            child: const Icon(Icons.storefront_outlined,
                color: AppColors.goldBright, size: 18),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Halo, ${widget.currentUser.nama.split(' ').first}',
            style: const TextStyle(
                color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ]),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.goldBright, size: 22),
            tooltip: 'Logout',
            onPressed: _showLogoutDialog,
          ),
        ],
      ),
      body: IndexedStack(index: _idx, children: _screens),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.inkDeep,
        indicatorColor: AppColors.goldBright.withOpacity(0.2),
        selectedIndex: _idx,
        onDestinationSelected: (i) {
          setState(() {
            if (i == 1) {
              _ordersRefreshKey++;
              _buildScreens();
            }
            _idx = i;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book, color: AppColors.goldBright),
            label: 'Buku Saya',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_outlined),
            selectedIcon: Icon(Icons.receipt, color: AppColors.goldBright),
            label: 'Pesanan',
          ),
          NavigationDestination(
            icon: Icon(Icons.attach_money_outlined),
            selectedIcon: Icon(Icons.attach_money, color: AppColors.goldBright),
            label: 'Pendapatan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.goldBright),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
