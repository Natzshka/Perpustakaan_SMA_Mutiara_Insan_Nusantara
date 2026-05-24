/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:perpustakaan_yasmin/screens/transactions/return_history_screen.dart';

/// Widget Import
import '../../widgets/clock_card.dart';
import '../navigation/main_navigation_screen.dart';

/// Screen Import
import '../transactions/borrow_screen.dart';
import '../transactions/return_book_screen.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: 0,
            left: 20,
            right: 20,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 40),

              /// TITLE
              const Text(
                'Manajemen Transaksi Buku',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2041),
                ),
              ),

              const SizedBox(height: 24),

              /// GRID MENU
              GridView.count(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.05,
                children: [

                  _buildMenuCard(
                    icon: LucideIcons.bookDown,
                    title: 'Pinjam Buku',
                    subtitle:
                    'Input data peminjaman buku',
                    color: Colors.indigo,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 3, childScreen: const BorrowScreen()),
                          ));
                    },
                  ),

                  _buildMenuCard(
                    icon: LucideIcons.bookMarked,
                    title: 'Kembalikan Buku',
                    subtitle:
                    'Input data pengembalian buku',
                    color: Colors.green,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 3, childScreen: const ReturnScreen()),
                          ));
                    },
                  ),

                  _buildMenuCard(
                    icon: LucideIcons.history,
                    title: 'History',
                    subtitle:
                    'Riwayat aktivitas buku',
                    color: Colors.orange,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 3, childScreen: const ReturnHistoryScreen()),
                          ));
                    },
                  ),

                  _buildMenuCard(
                    icon: LucideIcons.bell,
                    title: 'Notifikasi',
                    subtitle:
                    'Status aktivitas buku',
                    color: Colors.redAccent,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),

      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,

        child: Container(
          padding: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.grey.withOpacity(0.08),
            ),
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              /// ICON
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.10),
                  borderRadius:
                  BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),

              const Spacer(),

              /// TITLE
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2041),
                ),
              ),

              const SizedBox(height: 6),

              /// SUBTITLE
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}