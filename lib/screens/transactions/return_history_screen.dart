import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../controllers/return_history_controller.dart';
import '../../models/pengembalianModel.dart';

import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/transaction/return_history_card.dart';

class ReturnHistoryScreen
    extends StatefulWidget {

  const ReturnHistoryScreen({
    super.key,
  });

  @override
  State<ReturnHistoryScreen> createState() => _ReturnHistoryScreenState();
}

class _ReturnHistoryScreenState extends State<ReturnHistoryScreen> {

  final ReturnHistoryController controller =
  ReturnHistoryController();

  final TextEditingController searchController =
  TextEditingController();

  List<pengembalianModel> histories = [];

  List<pengembalianModel> filteredHistories = [];

  bool isLoading = true;

  String activeFilter = '';

  @override
  void initState() {
    super.initState();
    fetchHistories();
  }

  Future<void> fetchHistories() async {

    final data =
    await controller.getHistories();

    setState(() {

      histories = data;

      filteredHistories = data;

      isLoading = false;
    });
  }

  void searchHistory(String keyword) {

    final query =
    keyword.toLowerCase();

    setState(() {

      filteredHistories =
          histories.where((item) {

            return

              item.namaSiswa
                  .toLowerCase()
                  .contains(query)

                  ||

                  item.judulBuku
                      .toLowerCase()
                      .contains(query);

          }).toList();
    });
  }

  void applyFilter(String filter) {

    setState(() {

      activeFilter = filter;

      final now = DateTime.now();

      if (filter == 'Hari Ini') {

        filteredHistories = histories.where((item) {

          final date =
          DateTime.parse(
            item.tanggalKembali,
          );

          return
            date.year == now.year &&
                date.month == now.month &&
                date.day == now.day;

        }).toList();

      }

      else if (filter == 'Minggu Ini') {

        filteredHistories = histories.where((item) {

          final date =
          DateTime.parse(
            item.tanggalKembali,
          );

          return now.difference(date).inDays <= 7;

        }).toList();
      }

      else if (filter == 'Bulan Ini') {

        filteredHistories = histories.where((item) {

          final date =
          DateTime.parse(
            item.tanggalKembali,
          );

          return
            date.year == now.year &&
                date.month == now.month;

        }).toList();
      }

      else {

        filteredHistories = histories;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(

        child: SingleChildScrollView(

          padding:
          const EdgeInsets.symmetric(
            horizontal: 20,
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const AppClockCard(),

              const SizedBox(height: 20),

              Searchbar(

                controller: searchController,

                onChanged: searchHistory,

                hintText: 'Cari histori...',

                onFilterTap: () {

                  showModalBottomSheet(

                    context: context,

                    builder: (context) {

                      return Container(

                        padding: const EdgeInsets.all(24),

                        child: Column(

                          mainAxisSize: MainAxisSize.min,

                          children: [

                            const Text(

                              'Filter Histori',

                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 24),

                            /// HARI INI
                            ListTile(

                              leading: const Icon(
                                LucideIcons.calendarDays,
                              ),

                              title: const Text(
                                'Hari Ini',
                              ),

                              onTap: () {

                                applyFilter(
                                  'Hari Ini',
                                );

                                Navigator.pop(context);
                              },
                            ),

                            /// MINGGU INI
                            ListTile(

                              leading: const Icon(
                                LucideIcons.calendarRange,
                              ),

                              title: const Text(
                                'Minggu Ini',
                              ),

                              onTap: () {

                                applyFilter(
                                  'Minggu Ini',
                                );

                                Navigator.pop(context);
                              },
                            ),

                            /// BULAN INI
                            ListTile(

                              leading: const Icon(
                                LucideIcons.calendar,
                              ),

                              title: const Text(
                                'Bulan Ini',
                              ),

                              onTap: () {

                                applyFilter(
                                  'Bulan Ini',
                                );

                                Navigator.pop(context);
                              },
                            ),

                            /// RESET
                            ListTile(

                              leading: const Icon(
                                LucideIcons.refreshCcw,
                              ),

                              title: const Text(
                                'Reset Filter',
                              ),

                              onTap: () {

                                applyFilter('');

                                searchController.clear();

                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),

              if (activeFilter.isNotEmpty) ...[

                const SizedBox(height: 14),

                Container(

                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),

                  decoration: BoxDecoration(

                    color:
                    Colors.indigo.withOpacity(0.08),

                    borderRadius:
                    BorderRadius.circular(14),
                  ),

                  child: Row(

                    children: [

                      const Icon(

                        LucideIcons.slidersHorizontal,

                        size: 18,

                        color: Colors.indigo,
                      ),

                      const SizedBox(width: 8),

                      Expanded(

                        child: Text(

                          'Filter: $activeFilter',

                          style: const TextStyle(

                            color: Colors.indigo,

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          applyFilter('');

                        },

                        child: const Icon(

                          LucideIcons.x,

                          size: 18,

                          color: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 28),

              const Text(

                'Riwayat Pengembalian',

                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                  FontWeight.bold,
                  color: Color(0xFF1F2041),
                ),
              ),

              const SizedBox(height: 18),

              if (isLoading)

                const Center(
                  child:
                  CircularProgressIndicator(),
                )

              else if (
              filteredHistories.isEmpty)

                const Padding(

                  padding:
                  EdgeInsets.all(20),

                  child: Center(

                    child: Text(
                      'Belum ada histori',
                    ),
                  ),
                )

              else

                Column(

                  children:
                  filteredHistories.map((item) {

                    return ReturnHistoryCard(

                      borrowerName:
                      item.namaSiswa,

                      bookTitle:
                      item.judulBuku,

                      returnDate:
                      item.tanggalKembali,
                    );

                  }).toList(),
                ),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}