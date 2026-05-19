/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Widget Import
import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/fab.dart';
import '../../widgets/book/book_detail_bottomsheet.dart';
import '../../widgets/book/book_form_bottomsheet.dart';
import '../../widgets/delete_confirm_dialog.dart';

/// Logic Import
import '../../controllers/books_controller.dart';
import '../../models/bukuModel.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {

  final BukuController bukuController = BukuController();

  final TextEditingController searchController = TextEditingController();

  List<bukuModel> books = [];
  List<bukuModel> filteredBooks = [];

  bool isLoading = true;

  String activeFilter = '';

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {

    final result = await bukuController.getBooks();

    setState(() {
      books = result;
      filteredBooks = result;
      isLoading = false;
    });
  }

  void searchBooks(String keyword) {
    final query = keyword.toLowerCase();
    setState(() {
      filteredBooks =
          books.where((book) {
            return
              book.judulBuku
                  .toLowerCase()
                  .contains(query)
                  ||
                  book.pengarang
                      .toLowerCase()
                      .contains(query)
                  ||
                  book.penerbit
                      .toLowerCase()
                      .contains(query)
                  ||
                  book.isbn
                      .toLowerCase()
                      .contains(query);
          }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD), // Background sedikit lebih soft

      /// FAB
      floatingActionButton: AppFab(
        onPressed: () {
          showBookFormBottomSheet(

            context: context,

            onSuccess: () {
              loadBooks();
            },
          );
        }
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: SafeArea(
        // Menghilangkan top padding di SafeArea agar Clock Card nempel ke atas dengan rapi
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
              top: 0,
              left: 20,
              right: 20
          ), // Padding kiri-kanan tetap 20, top diatur ke 0
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 20),

              // Sisa Konten di bungkus Padding agar konsisten rapi
              Padding(
                padding: const EdgeInsets.all(0.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// SEARCH BAR
                    Searchbar(

                      controller: searchController,
                      onChanged: searchBooks,
                      hintText: 'Cari buku...',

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

                                    'Filter Buku',

                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  /// TERBARU
                                  ListTile(

                                    leading: const Icon(
                                      LucideIcons.clock3,
                                    ),

                                    title: const Text(
                                      'Urutkan Terbaru',
                                    ),

                                    onTap: () {

                                      setState(() {

                                        activeFilter = 'Terbaru';

                                        filteredBooks.sort(

                                              (a, b) =>

                                              b.idBuku.compareTo(
                                                a.idBuku,
                                              ),
                                        );
                                      });

                                      Navigator.pop(context);
                                    },
                                  ),

                                  /// A-Z
                                  ListTile(

                                    leading: const Icon(
                                      LucideIcons.arrowUpAZ,
                                    ),

                                    title: const Text(
                                      'Urutkan Judul A-Z',
                                    ),

                                    onTap: () {

                                      setState(() {

                                        activeFilter = 'Judul A-Z';

                                        filteredBooks.sort(

                                              (a, b) =>

                                              a.judulBuku.compareTo(
                                                b.judulBuku,
                                              ),
                                        );
                                      });

                                      Navigator.pop(context);
                                    },
                                  ),

                                  /// STOK TERSEDIA
                                  ListTile(

                                    leading: const Icon(
                                      LucideIcons.packageCheck,
                                    ),

                                    title: const Text(
                                      'Stok Tersedia',
                                    ),

                                    onTap: () {

                                      setState(() {

                                        activeFilter = 'Stok Tersedia';

                                        filteredBooks = books.where(

                                              (book) =>

                                          (int.tryParse(
                                            book.stokTersedia.toString(),
                                          ) ?? 0) > 0,

                                        ).toList();
                                      });

                                      Navigator.pop(context);
                                    },
                                  ),

                                  /// STOK HABIS
                                  ListTile(

                                    leading: const Icon(
                                      LucideIcons.packageX,
                                    ),

                                    title: const Text(
                                      'Stok Habis',
                                    ),

                                    onTap: () {

                                      setState(() {

                                        activeFilter = 'Stok Habis';

                                        filteredBooks = books.where(

                                              (book) =>

                                          (int.tryParse(
                                            book.stokTersedia.toString(),
                                          ) ?? 0) <= 0,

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

                                        filteredBooks = books;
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
                                  filteredBooks = books;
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

                    /// TITLE SECTION
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Koleksi Buku',
                          style: TextStyle(
                            fontSize: 22, // Ukuran font title diperproporsional
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2041),
                          ),
                        ),
                        Text(
                          '${filteredBooks.length} Total',
                          style: TextStyle(
                            color: const Color(0xFF5A5CE5),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// BOOK LIST
                    isLoading

                        ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(),
                      ),
                    )

                        : filteredBooks.isEmpty

                        ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'Belum ada data buku',
                          style: TextStyle(
                            color: Colors.indigo,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    )

                        : Column(

                      children: filteredBooks.map((book) {

                        return Padding(

                          padding: const EdgeInsets.only(
                            bottom: 14,
                          ),

                          child: _buildBookCard(

                            title: book.judulBuku,

                            author: book.pengarang,

                            stock: book.stokTersedia.toString(),

                            image:
                            'https://images.unsplash.com/photo-1544947950-fa07a98d237f',

                            onTap: () {
                              showBookDetailBottomSheet(
                                context: context,
                                book: book,
                              );
                            },

                            onEdit: () {

                              showBookFormBottomSheet(

                                context: context,

                                onSuccess: () {
                                  loadBooks();
                                },

                                book: book,
                              );
                            },

                            onDelete: () async {
                              final confirm = await showDeleteDialog(
                                context: context,
                                title: 'Hapus Buku',
                                message: 'Yakin ingin menghapus ${book.judulBuku}?',
                              );

                              if(confirm == true) {
                                await bukuController.deleteBook(book.idBuku,);
                                loadBooks();

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  SnackBar(

                                    content: const Text(
                                      'Buku berhasil dihapus',
                                    ),
                                  ),
                                );
                              }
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookCard({
    required String image,
    required String title,
    required String author,
    required String stock,
    required VoidCallback onTap,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Konsisten menggunakan radius 20
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// COLOURED IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              image,
              width: 75,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          /// INFO CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3
                  ),
                  decoration: BoxDecoration(
                    color: int.parse(stock) > 0
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                      int.parse(stock) > 0
                          ? 'Stok: $stock'
                          : 'Stok Habis',
                    style: TextStyle(
                      color: int.parse(stock) > 0
                          ? Colors.green
                          : Colors.red,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17, // Lebih pas untuk ukuran kartu mobile
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2041),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  author,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          /// ACTION BUTTONS (Ditaruh di kanan/samping agar layout vertikal hemat tempat)
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                onPressed: onEdit,
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
                icon: const Icon(LucideIcons.pencil, size: 22, color: Color(0xFF5A5CE5)),
              ),
              IconButton(
                onPressed: onDelete,
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
                icon: const Icon(LucideIcons.trash2, size: 22, color: Colors.redAccent),
              ),
            ],
          )
        ],
      ),
    )
    );
  }
}