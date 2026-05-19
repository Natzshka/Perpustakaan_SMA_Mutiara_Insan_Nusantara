import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../controllers/log_kunjungan_controller.dart';
import '../../core/session.dart';
import '../../models/logKunjunganModel.dart';
import '../snackbar_notification.dart';

Future<void> showVisitFormBottomSheet({
  required BuildContext context,
  required VisitController visitController,
  required VoidCallback onSuccess,
  logKunjunganModel? visit,
}) async {
  final namaController = TextEditingController(
    text: visit?.namaSiswa ?? '',
  );

  final kelasController = TextEditingController(
    text: visit?.kelas ?? '',
  );

  final keperluanController = TextEditingController(
    text: visit?.keperluan ?? '',
  );

  final isEdit = visit != null;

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
        // Mempertahankan tinggi sesuai request awal
        height: MediaQuery.of(context).size.height * 0.95,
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

              // Judul dengan Tipografi M3
              Text(
                isEdit ? 'Edit Kunjungan' : 'Tambah Kunjungan',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 24),

              /// NAMA FIELD
              _buildTextField(
                context: context,
                controller: namaController,
                label: 'Nama Siswa',
                icon: LucideIcons.user,
              ),
              const SizedBox(height: 16),

              /// KELAS FIELD
              _buildTextField(
                context: context,
                controller: kelasController,
                label: 'Kelas',
                icon: LucideIcons.graduationCap,
              ),
              const SizedBox(height: 16),

              /// KEPERLUAN FIELD
              _buildTextField(
                context: context,
                controller: keperluanController,
                label: 'Keperluan',
                icon: LucideIcons.clipboardList,
              ),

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
                              ? await visitController.updateVisit(
                            idKunjungan: visit.idKunjungan,
                            namaSiswa: namaController.text,
                            kelas: kelasController.text,
                            keperluan: keperluanController.text,
                          )
                              : await visitController.addVisit(
                            namaSiswa: namaController.text,
                            kelas: kelasController.text,
                            keperluan: keperluanController.text,
                            idAdmin: Session.idAdmin!,
                          );

                          if (result == 'success') {
                            Navigator.pop(context);
                            onSuccess();
                            showAppSnackBar(
                              context: context,
                              message: isEdit
                                  ? 'Kunjungan berhasil diperbarui'
                                  : 'Kunjungan berhasil ditambahkan',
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

/// Helper Reusable TextField Widget untuk menjaga kebersihan kode
Widget _buildTextField({
  required BuildContext context,
  required TextEditingController controller,
  required String label,
  required IconData icon,
}) {
  final colorScheme = Theme.of(context).colorScheme;

  return TextField(
    controller: controller,
    style: TextStyle(color: colorScheme.onSurface),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20, color: colorScheme.onSurfaceVariant),
      labelStyle: TextStyle(color: colorScheme.onSurfaceVariant),

      // Desain Border Melengkung M3 yang Konsisten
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