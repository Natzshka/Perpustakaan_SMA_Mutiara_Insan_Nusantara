import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:perpustakaan_yasmin/screens/navigation/main_navigation_screen.dart';

import '../../core/session.dart';
import '../../core/services/supabase_service.dart';
import '../../widgets/clock_card.dart';
import '../../core/route_observer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with RouteAware {

  int totalBooks = 0;
  int totalBorrows = 0;
  int totalReturns = 0;
  int totalVisits = 0;

  bool isLoading = true;

  @override
  void didChangeDependencies() {

    super.didChangeDependencies();

    routeObserver.subscribe(
      this,
      ModalRoute.of(context)!,
    );
  }

  @override
  void didPopNext() {

    /// refresh statistik
    loadStatistics();

    super.didPopNext();
  }

  @override
  void dispose() {

    routeObserver.unsubscribe(this);

    super.dispose();
  }

  Future<void> loadStatistics() async {

    try {

      /// TOTAL BUKU
      final books =
      await SupabaseService.client
          .from('buku')
          .select();

      /// TOTAL PEMINJAMAN AKTIF
      final borrows =
      await SupabaseService.client
          .from('peminjaman')
          .select()
          .inFilter(
        'status',
        [
          'Dipinjam',
          'Sebagian',
        ],
      );

      /// TOTAL PENGEMBALIAN
      final returns =
      await SupabaseService.client
          .from('pengembalian')
          .select();

      /// TANGGAL HARI INI
      final now = DateTime.now();

      final startOfDay = DateTime(
        now.year,
        now.month,
        now.day,
      );

      final endOfDay = DateTime(
        now.year,
        now.month,
        now.day + 1,
      );

      /// TOTAL KUNJUNGAN HARI INI
      final visits =
      await SupabaseService.client

          .from('log_kunjungan')

          .select()

          .gte(
        'tanggal_kunjungan',
        startOfDay.toIso8601String(),
      )

          .lt(
        'tanggal_kunjungan',
        endOfDay.toIso8601String(),
      );

      setState(() {

        totalBooks = books.length;

        totalBorrows = borrows.length;

        totalReturns = returns.length;

        totalVisits = visits.length;

        isLoading = false;
      });

    } catch (e) {

      print(e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    loadStatistics();
  }

  @override
  Widget build(BuildContext context) {

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: 20,
          ),
          child: Column(
            children: [
              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 20),

              /// WELCOME CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF1E1B5C),
                      Color(0xFF2E2A7B),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Selamat Pagi,',
                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.9),
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Halo, ${Session.nama?.split(' ').first ?? ''}!',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 4,),
                        ));
                      },
                      child: Container(
                        padding: EdgeInsets.only(
                          left: 12,
                          right: 0,
                          top: 8,
                          bottom: 0,
                        ),

                        child: const Icon(
                          LucideIcons.userCog,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// STATS GRID
              GridView.count(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.05,
                children: [

                  _buildStatCard(
                    icon: LucideIcons.bookCopy,
                    title: 'Buku Dipinjam',
                    value: totalBorrows.toString(),
                    onIconTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 3,),
                      ));
                    },
                    statusWidget: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Stabil',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildStatCard(
                    icon: LucideIcons.barChart2,
                    title: 'Log Kunjungan',
                    value: totalVisits.toString(),
                    onIconTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 1,),
                          ));
                      },
                    statusWidget: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Stabil',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildStatCard(
                    icon: LucideIcons.bookOpen,
                    title: 'Total Buku',
                    value: totalBooks.toString(),
                    onIconTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 2,),
                          ));
                      },
                    statusWidget: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Stabil',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildStatCard(
                    icon: LucideIcons.bookOpenCheck,
                    title: 'Buku Kembali',
                    value: totalReturns.toString(),
                    onIconTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen(initialIndex: 3,),
                          ));
                      },
                    statusWidget: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Stabil',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// REPORT CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(30),
                ),
                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          Text(
                            'Rekap Laporan',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight:
                              FontWeight.bold,
                              color:
                              colorScheme.primary,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            'Unduh dan tinjau laporan aktivitas perpustakaan',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey.shade700,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    Container(
                      width: 135,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7EBF8),
                        borderRadius:
                        BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [

                          CircleAvatar(
                            radius: 24,
                            backgroundColor:
                            Colors.white,
                            child: Icon(
                              LucideIcons.clipboardList,
                              color:
                              colorScheme.primary,
                            ),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Laporan Bulanan',
                            textAlign:
                            TextAlign.center,
                            style: TextStyle(
                              fontWeight:
                              FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// Function Build Card
  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Widget statusWidget,
    required VoidCallback onIconTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Colors.indigo),
              statusWidget,
            ],
          ),

          // Baris Bawah: Judul/Title Kartu
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),

          // Baris Tengah: Angka VALUE dan Icon Detail yang bisa diklik
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              isLoading

                  ? const SizedBox(

                width: 20,
                height: 20,

                child:
                CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              )
                  : Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Trik agar bisa diklik: Bungkus icon dengan GestureDetector atau InkWell
              GestureDetector(
                onTap: onIconTap,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.arrowDownRight,
                    size: 22,
                    color: Colors.indigo,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}