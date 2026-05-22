import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../widgets/clock_card.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/transaction/return_book_card.dart';

class ReturnScreen extends StatelessWidget {
  const ReturnScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF8F9FD),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const AppClockCard(),

              const SizedBox(height: 20),

              Searchbar(

                controller:
                TextEditingController(),

                onChanged: (value) {},

                hintText:
                'Cari pengembalian...',

                onFilterTap: () {},
              ),

              const SizedBox(height: 28),

              const Text(

                'Daftar Pengembalian',

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2041),
                ),
              ),

              const SizedBox(height: 18),

              ReturnCard(

                borrowerName:
                'Rizky Maulana',

                bookTitle:
                'Filosofi Teras',

                returnDate:
                '20 Mei 2026',

                fine: 'Rp0',

                onTap: () {},
              ),

              const SizedBox(height: 14),

              ReturnCard(

                borrowerName:
                'Dina Putri',

                bookTitle:
                'Atomic Habits',

                returnDate:
                '18 Mei 2026',

                fine: 'Rp10.000',

                onTap: () {},
              ),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}