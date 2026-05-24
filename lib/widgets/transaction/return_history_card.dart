import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ReturnHistoryCard
    extends StatelessWidget {

  final String borrowerName;
  final String bookTitle;
  final String returnDate;

  const ReturnHistoryCard({

    super.key,

    required this.borrowerName,
    required this.bookTitle,
    required this.returnDate,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(
        bottom: 14,
      ),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),

      child: Row(

        children: [

          Container(

            width: 56,
            height: 56,

            decoration: BoxDecoration(

              color:
              Colors.indigo
                  .withOpacity(0.1),

              borderRadius:
              BorderRadius.circular(16),
            ),

            child: const Icon(
              LucideIcons.history,
              color: Colors.indigo,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  borrowerName,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(bookTitle),

                const SizedBox(height: 6),

                Text(

                  returnDate,

                  style: TextStyle(
                    color:
                    Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Container(

            padding:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            decoration: BoxDecoration(

              color:
              Colors.green
                  .withOpacity(0.1),

              borderRadius:
              BorderRadius.circular(12),
            ),

            child: const Text(

              'Selesai',

              style: TextStyle(

                color: Colors.green,

                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}