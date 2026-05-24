/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Wigdet Import
import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/transaction/return_book_card.dart';
import '../../widgets/transaction/return_detail_bottomsheet.dart';

/// Logic Import
import '../../controllers/borrow_controller.dart';
import '../../models/peminjamanModel.dart';

class ReturnScreen extends StatefulWidget {
  const ReturnScreen({super.key});

  @override
  State<ReturnScreen> createState() => _ReturnScreenState();
}

class _ReturnScreenState extends State<ReturnScreen> {

  final BorrowController controller = BorrowController();

  List<peminjamanModel> borrows = [];
  bool isLoading = true;

  final TextEditingController
  searchController =
  TextEditingController();

  List<peminjamanModel>
  filteredBorrows = [];

  String activeFilter = 'Aktif';

  @override
  void initState() {
    super.initState();
    fetchBorrows();
  }

  Future<void> fetchBorrows() async {
    final data = await controller.getBorrows();

    setState(() {
      borrows = data;

      /// default tampil aktif saja
      filteredBorrows = data.where(

            (item) =>

        item.status !=
            'Dikembalikan semua',

      ).toList();

      isLoading = false;
    });
  }

  void searchBorrows(String keyword) {

    final query =
    keyword.toLowerCase();

    setState(() {

      filteredBorrows =
          borrows.where((item) {

            /// cari nama siswa
            final matchStudent =
            item.namaSiswa
                .toLowerCase()
                .contains(query);

            /// cari judul buku
            final matchBook =
            item.detailPeminjaman.any(

                  (book) =>

                  book.judulBuku
                      .toLowerCase()
                      .contains(query),
            );

            return
              matchStudent || matchBook;

          }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 20),

              Searchbar(

                controller: searchController,

                onChanged: searchBorrows,

                hintText:
                'Cari pengembalian...',

                onFilterTap: () {

                  showModalBottomSheet(

                    context: context,

                    builder: (_) {

                      return Container(

                        padding:
                        const EdgeInsets.all(24),

                        child: Column(

                          mainAxisSize:
                          MainAxisSize.min,

                          children: [

                            const Text(

                              'Filter Pengembalian',

                              style: TextStyle(
                                fontSize: 20,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// AKTIF
                            ListTile(

                              leading: const Icon(
                                LucideIcons.clock3,
                              ),

                              title: const Text(
                                'Aktif',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter =
                                  'Aktif';

                                  filteredBorrows =
                                      borrows.where(

                                            (item) =>

                                        item.status !=
                                            'Dikembalikan semua',

                                      ).toList();
                                });

                                Navigator.pop(context);
                              },
                            ),

                            /// SEMUA
                            ListTile(

                              leading: const Icon(
                                LucideIcons.list,
                              ),

                              title: const Text(
                                'Semua',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter =
                                  'Semua';

                                  filteredBorrows =
                                      borrows;
                                });

                                Navigator.pop(context);
                              },
                            ),

                            /// SELESAI
                            ListTile(

                              leading: const Icon(
                                LucideIcons.checkCheck,
                              ),

                              title: const Text(
                                'Selesai',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter =
                                  'Selesai';

                                  filteredBorrows =
                                      borrows.where(

                                            (item) =>

                                        item.status ==
                                            'Dikembalikan semua',

                                      ).toList();
                                });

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

                                setState(() {

                                  activeFilter = '';

                                  filteredBorrows = borrows;
                                });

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
                    Colors.indigo
                        .withOpacity(0.08),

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

                          setState(() {

                            activeFilter = '';
                            filteredBorrows = borrows;
                          });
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

              const SizedBox(height: 20),

              const Text(
                'Daftar Pengembalian',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              if (isLoading)
                ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredBorrows.length,

                  itemBuilder: (context, index) {

                    final item = filteredBorrows[index];

                    /// ambil semua judul buku
                    final books = item.detailPeminjaman;

                    String bookTitle;

                    if (books.isEmpty) {
                      bookTitle = '-';
                    } else if (books.length == 1) {
                      bookTitle = books.first.judulBuku;
                    } else {
                      bookTitle =
                      '${books.first.judulBuku} + ${books.length - 1} lainnya';
                    }

                    return ReturnCard(
                      borrowerName: item.namaSiswa,
                      bookTitle: bookTitle,
                      returnDate: item.tanggalJatuhTempo,
                      status: item.status,
                      onTap: () async {

                        final result =
                        await showModalBottomSheet(

                          context: context,

                          isScrollControlled: true,

                          backgroundColor: Colors.transparent,

                          builder: (_) {

                            return ReturnDetailBottomSheet(
                              borrow: item,
                              onUpdated: () async {
                                await fetchBorrows();
                              },
                            );
                          },
                        );

                        /// REFRESH DATA
                        if (result == true) {

                          await fetchBorrows();
                        }
                      },
                    );

                  },
                ),

              // Spacer bawah agar list item terakhir tidak tertimpa navbar transparan
              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}