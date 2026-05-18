/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Widget Import
import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/fab.dart';
import '../../widgets/book/book_detail_bottomsheet.dart';

/// Logic Import
import '../../controllers/books_controller.dart';
import '../../models/bukuModel.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {

  final BukuController bukuController =
  BukuController();

  List<bukuModel> books = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {

    final result =
    await bukuController.getBooks();

    setState(() {
      books = result;
      isLoading = false;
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
          // Aksi saat FAB ditekan, misalnya navigasi ke halaman tambah buku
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
                    //const Searchbar(),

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
                          '${books.length} Total',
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

                        : books.isEmpty

                        ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'Belum ada data buku',
                        ),
                      ),
                    )

                        : Column(

                      children: books.map((book) {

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
                onPressed: () {},
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
                icon: const Icon(LucideIcons.pencil, size: 22, color: Color(0xFF5A5CE5)),
              ),
              IconButton(
                onPressed: () {},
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