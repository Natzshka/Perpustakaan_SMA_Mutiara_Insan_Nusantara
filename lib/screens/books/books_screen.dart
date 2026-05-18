// lib/screens/books/books_screen.dart
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/fab.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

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
                          '4 Total',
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
                    _buildBookCard(
                      image: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f',
                      title: 'Vagabond',
                      author: 'Takehiko Inoue',
                      category: 'Pengembangan Diri',
                    ),

                    const SizedBox(height: 14),

                    _buildBookCard(
                      image: 'https://images.unsplash.com/photo-1512820790803-83ca734da794',
                      title: 'Vinland Saga',
                      author: 'Makoto Yukimura',
                      category: 'Keikhlasan',
                    ),

                    const SizedBox(height: 14),

                    _buildBookCard(
                      image: 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d',
                      title: 'The Climber',
                      author: 'Shin-Ichi Sakamoto',
                      category: 'Filsafat',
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
    required String category,
  }) {
    return Container(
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
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8ECFF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    category,
                    style: const TextStyle(
                      color: Color(0xFF5A5CE5),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18, // Lebih pas untuk ukuran kartu mobile
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2041),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  author,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 14,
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
                icon: const Icon(LucideIcons.pencil, size: 20, color: Color(0xFF5A5CE5)),
              ),
              IconButton(
                onPressed: () {},
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
                icon: const Icon(LucideIcons.trash2, size: 20, color: Colors.redAccent),
              ),
            ],
          )
        ],
      ),
    );
  }
}