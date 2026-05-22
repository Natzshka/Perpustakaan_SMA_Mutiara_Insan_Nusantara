import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../controllers/books_controller.dart';
import '../../core/session.dart';
import '../../models/bukuModel.dart';
import '../snackbar_notification.dart';

Future<void> showBookFormBottomSheet({
  required BuildContext context,
  required VoidCallback onSuccess,
  bukuModel? book,
}) async {
  final judulController = TextEditingController(
    text: book?.judulBuku ?? '',
  );
  final pengarangController = TextEditingController(
    text: book?.pengarang ?? '',
  );
  final penerbitController = TextEditingController(
    text: book?.penerbit ?? '',
  );
  final isbnController = TextEditingController(
    text: book?.isbn ?? '',
  );
  final stokController = TextEditingController(
    text: book?.stokTotal.toString() ?? '',
  );

  final BukuController bukuController = BukuController();
  final bool isEdit = book != null;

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
      final colorScheme = Theme.of(context).colorScheme;

      return SizedBox(

        height: MediaQuery.of(context).size.height * 0.92,

        child: Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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

              // Judul dengan Typography M3
              Text(
                  isEdit
                      ? 'Edit Buku'
                      : 'Tambah Buku',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 24),

              // Form fields dengan Lucide Icons dan M3 style
              _buildTextField(
                context: context,
                controller: judulController,
                label: 'Judul Buku',
                icon: LucideIcons.bookOpen,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                context: context,
                controller: pengarangController,
                label: 'Pengarang',
                icon: LucideIcons.user,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                context: context,
                controller: penerbitController,
                label: 'Penerbit',
                icon: LucideIcons.building,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                context: context,
                controller: isbnController,
                label: 'ISBN',
                icon: LucideIcons.code2,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                context: context,
                controller: stokController,
                label: 'Stok Total',
                icon: LucideIcons.layers,
                keyboardType: TextInputType.number,
              ),

              // Spacer tetap di sini untuk mendorong tombol ke paling bawah
              const Spacer(),

              /// ACTION BUTTONS (BATAL & SIMPAN)
              Row(
                children: [
                  // Tombol Batal (Outlined M3 Style)
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colorScheme.error,
                          side: BorderSide(color: colorScheme.error.withOpacity(0.5)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(LucideIcons.x, size: 18),
                        label: const Text(
                          'Batal',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Tombol Utama (Filled M3 Style)
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          final result = isEdit
                              ? await bukuController.updateBook(
                            idBuku: book.idBuku,

                            judulBuku:
                            judulController.text,

                            pengarang:
                            pengarangController.text,

                            penerbit:
                            penerbitController.text,

                            isbn:
                            isbnController.text,

                            stokTotal:
                            stokController.text,
                          )
                              : await bukuController.addBook(
                            judulBuku:
                            judulController.text,

                            pengarang:
                            pengarangController.text,

                            penerbit:
                            penerbitController.text,

                            isbn:
                            isbnController.text,

                            stokTotal:
                            stokController.text,

                            idAdmin:
                            Session.idAdmin!,
                          );

                          if (result == 'success') {
                            Navigator.pop(context);
                            onSuccess();
                            showAppSnackBar(
                              context: context,
                              message: isEdit
                                  ? 'Buku berhasil diperbarui'
                                  : 'Buku berhasil ditambahkan',
                              icon: LucideIcons.checkCircle,
                              color: Colors.green,
                            );
                          } else {
                            showAppSnackBar(
                              context: context,
                              message: result,
                              icon: LucideIcons.xCircle,
                              color: colorScheme.error,
                            );
                          }
                        },
                        icon: Icon(isEdit ? LucideIcons.refreshCw : LucideIcons.check, size: 18),
                        label: Text(
                          isEdit ? 'Update' : 'Simpan',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildTextField({
  required BuildContext context,
  required TextEditingController controller,
  required String label,
  required IconData icon,
  TextInputType? keyboardType,
}) {
  final colorScheme = Theme.of(context).colorScheme;

  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    style: TextStyle(color: colorScheme.onSurface),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20, color: colorScheme.onSurfaceVariant),
      // Border melengkung halus khas Material 3
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
  );
}