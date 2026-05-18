import 'package:flutter/material.dart';

import '../../models/bukuModel.dart';

Future<void> showBookDetailBottomSheet({
  required BuildContext context,
  required bukuModel book,
}) async {

  showModalBottomSheet(

    context: context,

    isScrollControlled: true,

    backgroundColor: Colors.white,

    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(28),
      ),
    ),

    builder: (context) {

      return Padding(

        padding: const EdgeInsets.all(24),

        child: Column(

          mainAxisSize: MainAxisSize.min,

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// HANDLE
            Center(
              child: Container(
                width: 50,
                height: 5,

                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius:
                  BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// TITLE
            Text(
              book.judulBuku,

              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              book.pengarang,

              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 16,
              ),
            ),

            SizedBox(
              height: 24,
              child: Divider(
                color: Colors.grey.withOpacity(0.2),
                height: 1,
              ),
            ),

            _buildInfoTile(
              label: 'Penerbit:',
              value: book.penerbit,
            ),

            _buildInfoTile(
              label: 'ISBN:',
              value: book.isbn,
            ),

            _buildInfoTile(
              label: 'Stok Total:',
              value: book.stokTotal.toString(),
            ),

            _buildInfoTile(
              label: 'Stok Tersedia',
              value: book.stokTersedia.toString(),
            ),

            _buildInfoTile(
              label: 'Tanggal Input',
              value: book.tanggalInput,
            ),

            const SizedBox(height: 30),
          ],
        ),
      );
    },
  );
}

Widget _buildInfoTile({
  required String label,
  required String value,
}) {

  return Padding(

    padding: const EdgeInsets.only(
      bottom: 16,
    ),

    child: Row(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        SizedBox(
          width: 120,

          child: Text(
            label,

            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        Expanded(
          child: Text(
            value,

            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}