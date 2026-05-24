import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class BorrowCard extends StatelessWidget {

  final String borrowerName;
  final String bookTitle;
  final String borrowDate;
  final String status;

  final VoidCallback onTap;
  final VoidCallback onEdit;

  const BorrowCard({
    super.key,
    required this.borrowerName,
    required this.bookTitle,
    required this.borrowDate,
    required this.status,
    required this.onTap,
    required this.onEdit,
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

    final bool isLate =
        status == 'Terlambat';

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

            /// ICON
            Container(

              width: 56,
              height: 56,

              decoration: BoxDecoration(

                color: isLate

                    ? Colors.red.withOpacity(0.1)

                    : Colors.indigo.withOpacity(0.1),

                borderRadius:
                BorderRadius.circular(16),
              ),

              child: Icon(

                LucideIcons.bookOpen,

                color:
                isLate
                    ? Colors.red
                    : Colors.indigo,
              ),
            ),

            const SizedBox(width: 14),

            /// CONTENT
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

                    style: TextStyle(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(

                    borrowDate,

                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            /// EDIT BUTTON
            Column(

              crossAxisAlignment:
              CrossAxisAlignment.end,

              children: [

                Container(

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(

                    color:
                    isLate
                        ? Colors.red.withOpacity(0.1)
                        : Colors.green.withOpacity(0.1),

                    borderRadius:
                    BorderRadius.circular(12),
                  ),

                  child: Text(

                    getStatusLabel(),

                    style: TextStyle(

                      color:
                      isLate
                          ? Colors.red
                          : Colors.green,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                InkWell(

                  onTap: onEdit,

                  borderRadius:
                  BorderRadius.circular(10),

                  child: Container(

                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),

                    decoration: BoxDecoration(

                      color:
                      Colors.indigo.withOpacity(0.1),

                      borderRadius:
                      BorderRadius.circular(10),
                    ),

                    child: Row(

                      mainAxisSize: MainAxisSize.min,

                      children: const [

                        Icon(
                          LucideIcons.pencil,
                          size: 16,
                          color: Colors.indigo,
                        ),

                        SizedBox(width: 6),

                        Text(

                          'Edit',

                          style: TextStyle(

                            color: Colors.indigo,

                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}