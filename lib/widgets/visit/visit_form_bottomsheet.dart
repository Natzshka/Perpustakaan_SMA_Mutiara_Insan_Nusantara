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

      return SizedBox(

        height: MediaQuery.of(context).size.height * 0.95,

        child: Padding(

          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,

            bottom:
            MediaQuery.of(context)
                .viewInsets
                .bottom + 24,
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              /// HANDLE
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 16,
                  ),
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
              ),

              Text(
                isEdit
                    ? 'Edit Kunjungan'
                    : 'Tambah Kunjungan',

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              /// NAMA
              TextField(
                controller: namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Siswa',
                  prefixIcon: const Icon(
                    LucideIcons.user,
                  ),
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(18),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// KELAS
              TextField(
                controller: kelasController,
                decoration: InputDecoration(
                  labelText: 'Kelas',
                  prefixIcon: const Icon(
                    LucideIcons.graduationCap,
                  ),
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(18),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// KEPERLUAN
              TextField(
                controller: keperluanController,

                decoration: InputDecoration(
                  labelText: 'Keperluan',
                  prefixIcon: const Icon(
                    LucideIcons.clipboardList,
                  ),
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(18),
                  ),
                ),
              ),

              const Spacer(),

              /// BUTTON
              Row(
                children: [

                  Expanded(
                    child: SizedBox(
                      height: 56,

                      child: FilledButton(

                        style: FilledButton.styleFrom(

                          backgroundColor: Colors.red[300],
                          foregroundColor: Colors.white,

                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Batal',
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: SizedBox(
                      height: 56,

                      child: FilledButton(

                        style: FilledButton.styleFrom(

                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () async {

                          final result = isEdit

                              ? await visitController.updateVisit(

                            idKunjungan:
                            visit.idKunjungan,

                            namaSiswa:
                            namaController.text,

                            kelas:
                            kelasController.text,

                            keperluan:
                            keperluanController.text,
                          )

                              : await visitController.addVisit(

                            namaSiswa:
                            namaController.text,

                            kelas:
                            kelasController.text,

                            keperluan:
                            keperluanController.text,

                            idAdmin:
                            Session.idAdmin!,
                          );

                          if(result == 'success') {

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
                                color: Colors.red,
                            );
                          }
                        },

                        child: Text(
                          isEdit
                              ? 'Update'
                              : 'Simpan',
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