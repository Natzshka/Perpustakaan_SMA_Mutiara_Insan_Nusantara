/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

/// Screen Import
import '../home/home_screen.dart';
import '../visits/visit_screen.dart';
import '../books/books_screen.dart';
import '../transactions/transaction_screen.dart';
import '../profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final int initialIndex;
  final Widget? childScreen;
  const MainNavigationScreen({
    super.key,
    this.initialIndex = 0,
    this.childScreen,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  final List<Widget> pages = [
    const HomeScreen(),
    const VisitScreen(),
    const BooksScreen(),
    const TransactionScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Menyesuaikan dengan tema aplikasi (Light/Dark mode)
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // extendBody diaktifkan agar konten halaman bisa mengalir di bawah navbar transparan jika dibutuhkan
      extendBody: true,

      body: widget.childScreen != null
          ? widget.childScreen!
          :IndexedStack(
            index: currentIndex,
            children: pages,
          ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Container(
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[900] : Colors.white,
              borderRadius: BorderRadius.circular(24), // Konsisten 24px
              boxShadow: [
                BoxShadow(
                  color: isDarkMode
                      ? Colors.black.withOpacity(0.3)
                      : Colors.indigo.withOpacity(0.06),
                  blurRadius: 24,
                  offset: const Offset(0, 8), // Bayangan jatuh ke bawah
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24), // Harus sama dengan Container
              child: SalomonBottomBar(
                currentIndex: currentIndex,
                onTap: (index) => setState(() => currentIndex = index),

                // Menambahkan margin internal agar item tidak terlalu mepet ke ujung container
                itemPadding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),

                // Animasi bawaan Salomon bisa kita atur kecepatannya (opsional)
                duration: const Duration(milliseconds: 300),

                items: [
                  // HOME
                  SalomonBottomBarItem(
                    icon: const Icon(LucideIcons.home, size: 22),
                    activeIcon: const Icon(LucideIcons.home, size: 22), // Bisa diganti icon solid jika ada
                    title: const Text('Home', style: TextStyle(fontWeight: FontWeight.w600)),
                    selectedColor: Colors.indigo,
                  ),

                  // KUNJUNGAN
                  SalomonBottomBarItem(
                    icon: const Icon(LucideIcons.clipboardList, size: 22),
                    title: const Text('Kunjungan', style: TextStyle(fontWeight: FontWeight.w600)),
                    selectedColor: Colors.indigo //[700], // Sedikit dipertegas warnanya agar kontras
                  ),

                  // BUKU
                  SalomonBottomBarItem(
                    icon: const Icon(LucideIcons.bookOpen, size: 22),
                    title: const Text('Buku', style: TextStyle(fontWeight: FontWeight.w600)),
                    selectedColor: Colors.indigo //[600],
                  ),

                  // TRANSAKSI
                  SalomonBottomBarItem(
                    icon: const Icon(LucideIcons.repeat, size: 22),
                    title: const Text('Transaksi', style: TextStyle(fontWeight: FontWeight.w600)),
                    selectedColor: Colors.indigo //[600],
                  ),

                  // PROFILE
                  SalomonBottomBarItem(
                    icon: const Icon(LucideIcons.userCircle, size: 22),
                    title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w600)),
                    selectedColor: Colors.indigo //[600], blueAccent bagus klo tema biru kek yasmin
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}