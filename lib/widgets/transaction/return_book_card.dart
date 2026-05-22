import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ReturnCard extends StatelessWidget {

  final String borrowerName;
  final String bookTitle;
  final String returnDate;
  final String fine;

  final VoidCallback onTap;

  const ReturnCard({
    super.key,
    required this.borrowerName,
    required this.bookTitle,
    required this.returnDate,
    required this.fine,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final bool hasFine = fine != 'Rp0';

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

              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),

              decoration: BoxDecoration(

                color: hasFine

                    ? Colors.orange.withOpacity(0.1)

                    : Colors.green.withOpacity(0.1),

                borderRadius:
                BorderRadius.circular(12),
              ),

              child: Text(

                fine,

                style: TextStyle(

                  color:
                  hasFine
                      ? Colors.orange
                      : Colors.green,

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