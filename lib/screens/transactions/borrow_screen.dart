/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Widget Import
import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/fab.dart';
import '../../widgets/transaction/borrow_card.dart';
import '../../widgets/transaction/borrow_form_bottomsheet.dart';
import '../../widgets/transaction/borrow_detail_bottomsheet.dart';

/// Logic Import
import '../../controllers/borrow_controller.dart';
import '../../models/peminjamanModel.dart';
import '../../models/bukuModel.dart';
import '../../controllers/books_controller.dart';

class BorrowScreen extends StatefulWidget {
  const BorrowScreen({super.key});

  @override
  State<BorrowScreen> createState() => _BorrowScreenState();
}

class _BorrowScreenState extends State<BorrowScreen> {

  final TextEditingController searchController = TextEditingController();

  final BorrowController borrowController = BorrowController();

  List<peminjamanModel> borrows = [];

  List<peminjamanModel> filteredBorrows = [];

  bool isLoading = true;

  List<bukuModel> books = [];

  final BukuController bukuController = BukuController();

  String activeFilter = 'Aktif';



  @override
  void initState() {
    super.initState();
    loadBorrows();
    loadBooks();
  }

  Future<void> loadBorrows() async {

    final result = await borrowController.getBorrows();

    setState(() {

      borrows = result;

      filteredBorrows = result.where(

            (item) =>

        item.status !=
            'Dikembalikan semua',

      ).toList();

      isLoading = false;
    });
  }

  void searchBorrow(String keyword) {

    final query =
    keyword.toLowerCase();

    setState(() {

      filteredBorrows =
          borrows.where((item) {

            return item.namaSiswa
                .toLowerCase()
                .contains(query)

                ||

                item.kelas
                    .toLowerCase()
                    .contains(query);

          }).toList();
    });
  }

  Future<void> loadBooks() async {

    final result =
    await bukuController.getBooks();

    setState(() {

      books = result;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF8F9FD),

      floatingActionButton: AppFab(
        onPressed: () {
          showBorrowFormBottomSheet(

            context: context,

            onSuccess: () {
              loadBorrows();
            },
            books: books,
          );
        },
      ),

      body: SafeArea(

        bottom: false,

        child: SingleChildScrollView(

          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 20),

              /// SEARCHBAR
              Searchbar(

                controller: searchController,

                onChanged: searchBorrow,

                hintText: 'Cari peminjaman...',

                onFilterTap: () {

                  showModalBottomSheet(

                    context: context,

                    builder: (context) {

                      return Container(

                        padding: const EdgeInsets.all(24),

                        child: Column(

                          mainAxisSize:
                          MainAxisSize.min,

                          children: [

                            const Text(

                              'Filter Peminjaman',

                              style: TextStyle(
                                fontSize: 20,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 24),

                            ListTile(

                              leading: const Icon(
                                LucideIcons.bookOpen,
                              ),

                              title: const Text(
                                'Aktif',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter = 'Aktif';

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

                            ListTile(

                              leading: const Icon(
                                LucideIcons.clock3,
                              ),

                              title: const Text(
                                'Terbaru',
                              ),

                              onTap: () {
                                setState(() {

                                  filteredBorrows.sort(

                                        (a, b) =>

                                        DateTime.parse(b.tanggalPinjam)
                                            .compareTo(

                                          DateTime.parse(a.tanggalPinjam),
                                        ),
                                  );
                                });

                                Navigator.pop(context);
                              },
                            ),

                            ListTile(

                              leading: const Icon(
                                LucideIcons.alertTriangle,
                              ),

                              title: const Text(
                                'Terlambat',
                              ),

                              onTap: () {

                                setState(() {

                                  filteredBorrows =
                                      borrows.where(
                                            (item) {

                                              return item.status == 'Terlambat';
                                        },
                                      ).toList();
                                });

                                Navigator.pop(context);
                              },
                            ),

                            ListTile(

                              leading: const Icon(
                                LucideIcons.checkCheck,
                              ),

                              title: const Text(
                                'Selesai',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter = 'Selesai';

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

                            ListTile(

                              leading: const Icon(
                                LucideIcons.list,
                              ),

                              title: const Text(
                                'Semua',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter = 'Semua';

                                  filteredBorrows = borrows;
                                });

                                Navigator.pop(context);
                              },
                            ),

                            ListTile(

                              leading: const Icon(
                                LucideIcons.refreshCcw,
                              ),

                              title: const Text(
                                'Reset Filter',
                              ),

                              onTap: () {

                                setState(() {

                                  activeFilter = 'Aktif';

                                  filteredBorrows =
                                      borrows.where(

                                            (item) =>

                                        item.status !=
                                            'Dikembalikan semua',

                                      ).toList();

                                  searchController.clear();
                                });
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

              const SizedBox(height: 28),

              /// TITLE
              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  const Text(

                    'Daftar Peminjaman',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2041),
                    ),
                  ),

                  Text(

                    '${filteredBorrows.length} Total',

                    style: const TextStyle(
                      color: Color(0xFF5A5CE5),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// LIST
              isLoading

                  ? const Center(

                child: Padding(

                  padding: EdgeInsets.all(20),

                  child:
                  CircularProgressIndicator(),
                ),
              )

                  : filteredBorrows.isEmpty

                  ? const Center(

                child: Padding(

                  padding: EdgeInsets.all(20),

                  child: Text(
                    'Belum ada data peminjaman',
                  ),
                ),
              )

                :Column(

                children: filteredBorrows.map((item) {

                  return Padding(

                    padding: const EdgeInsets.only(
                      bottom: 14,
                    ),

                    child: BorrowCard(

                      borrowerName: item.namaSiswa,

                      bookTitle: item.kelas,

                      borrowDate: item.tanggalPinjam,

                      status: item.status,

                      onTap: () {
                        showBorrowDetailBottomSheet(

                          context: context,

                          borrowerName: item.namaSiswa,

                          kelas: item.kelas,

                          borrowDate: item.tanggalPinjam,

                          dueDate: item.tanggalJatuhTempo,

                          status: item.status,

                          books: item.detailPeminjaman,
                        );
                      },

                      onEdit: () {

                        showBorrowFormBottomSheet(

                          context: context,

                          onSuccess: () {
                            loadBorrows();
                          },

                          books: books,

                          borrow: item,
                        );
                      },
                    ),
                  );

                }).toList(),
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