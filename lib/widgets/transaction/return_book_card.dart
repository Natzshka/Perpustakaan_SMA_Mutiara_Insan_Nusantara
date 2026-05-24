import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ReturnCard extends StatelessWidget {

  final String borrowerName;
  final String bookTitle;
  final String returnDate;
  final String status;

  final VoidCallback onTap;

  const ReturnCard({
    super.key,
    required this.borrowerName,
    required this.bookTitle,
    required this.returnDate,
    required this.status,
    required this.onTap,
  });

  String getStatusLabel() {

    switch (status) {

      case 'Dikembalikan semua':
        return 'Selesai';

      case 'Dikembalikan sebagian':
        return 'Sebagian';

      default:
        return 'Dipinjam';
    }
  }

  @override
  Widget build(BuildContext context) {

    final bool isReturned =
        status == 'Dikembalikan semua';

    return GestureDetector(

      onTap: onTap,

      child: Container(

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
                Colors.green.withOpacity(0.1),

                borderRadius:
                BorderRadius.circular(16),
              ),

              child: const Icon(
                LucideIcons.rotateCcw,
                color: Colors.green,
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

                  Text(
                    bookTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  Text(

                    returnDate,

                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            Container(

              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),

              decoration: BoxDecoration(

                color:
                status == 'Dikembalikan semua'

                    ? Colors.green.withOpacity(0.1)

                    : status == 'Dikembalikan sebagian'

                    ? Colors.orange.withOpacity(0.1)

                    : Colors.red.withOpacity(0.1),

                borderRadius:
                BorderRadius.circular(12),
              ),

              child: Text(

                getStatusLabel(),

                style: TextStyle(

                  color:
                  status == 'Dikembalikan semua'

                      ? Colors.green

                      : status == 'Dikembalikan sebagian'

                      ? Colors.orange

                      : Colors.red,

                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}