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

      filteredBorrows = result;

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
                                LucideIcons.refreshCcw,
                              ),

                              title: const Text(
                                'Reset Filter',
                              ),

                              onTap: () {

                                setState(() {

                                  filteredBorrows = borrows;

                                  searchController.clear();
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

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}