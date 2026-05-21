/// Package Import
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class BookCard extends StatelessWidget {

  final String image;
  final String title;
  final String author;
  final String stock;

  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const BookCard({
    super.key,
    required this.image,
    required this.title,
    required this.author,
    required this.stock,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: Colors.grey.withOpacity(0.1),
          ),
        ),

        child: Row(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// IMAGE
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

            /// CONTENT
            Expanded(

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  /// STOCK BADGE
                  Container(

                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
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

                  /// TITLE
                  Text(

                    title,

                    maxLines: 2,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(

                      fontSize: 17,

                      fontWeight: FontWeight.bold,

                      color: Color(0xFF1F2041),
                    ),
                  ),

                  const SizedBox(height: 2),

                  /// AUTHOR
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

            /// ACTION BUTTONS
            Column(

              mainAxisAlignment: MainAxisAlignment.start,

              children: [

                IconButton(

                  onPressed: onEdit,

                  constraints: const BoxConstraints(),

                  padding: const EdgeInsets.all(8),

                  icon: const Icon(
                    LucideIcons.pencil,
                    size: 22,
                    color: Color(0xFF5A5CE5),
                  ),
                ),

                IconButton(

                  onPressed: onDelete,

                  constraints: const BoxConstraints(),

                  padding: const EdgeInsets.all(8),

                  icon: const Icon(
                    LucideIcons.trash2,
                    size: 22,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}