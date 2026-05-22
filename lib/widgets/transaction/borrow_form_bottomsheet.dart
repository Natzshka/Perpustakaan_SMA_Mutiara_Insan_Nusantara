import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../controllers/borrow_controller.dart';
import '../../core/session.dart';
import '../../models/bukuModel.dart';
import '../snackbar_notification.dart';
import '../../models/peminjamanModel.dart';

Future<void> showBorrowFormBottomSheet({

  required BuildContext context,

  required VoidCallback onSuccess,

  required List<bukuModel> books,

  peminjamanModel? borrow,

}) async {

  final namaSiswaController =
  TextEditingController(
    text: borrow?.namaSiswa ?? '',
  );

  final kelasController =
  TextEditingController(
    text: borrow?.kelas ?? '',
  );

  final tanggalPinjamController =
  TextEditingController(
    text: borrow?.tanggalPinjam ?? '',
  );

  final tanggalJatuhTempoController =
  TextEditingController(
    text: borrow?.tanggalJatuhTempo ?? '',
  );

  /// DEFAULT DATE
  final now = DateTime.now();

  final dueDate = now.add(
    const Duration(days: 7),
  );

  tanggalPinjamController.text =
  '${now.year}-'
      '${now.month.toString().padLeft(2, '0')}-'
      '${now.day.toString().padLeft(2, '0')}';

  tanggalJatuhTempoController.text =
  '${dueDate.year}-'
      '${dueDate.month.toString().padLeft(2, '0')}-'
      '${dueDate.day.toString().padLeft(2, '0')}';

  final searchBookController =
  TextEditingController();

  final BorrowController borrowController =
  BorrowController();

  List<bukuModel> filteredBooks =
  List.from(books);

  List<bukuModel> selectedBooks =
  books.where((book) {

    return borrow?.detailPeminjaman.any(

          (detail) =>

      detail.idBuku == book.idBuku,

    ) ?? false;

  }).toList();

  final bool isEdit = borrow != null;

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

      final colorScheme =
          Theme.of(context).colorScheme;

      return StatefulBuilder(

        builder: (context, setModalState) {

          return SizedBox(

            height:
            MediaQuery.of(context).size.height *
                0.92,

            child: Padding(

              padding: EdgeInsets.only(

                left: 24,
                right: 24,
                top: 24,

                bottom:
                MediaQuery.of(context)
                    .viewInsets
                    .bottom +
                    24,
              ),

              child: Column(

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

                  const SizedBox(height: 20),

                  /// TITLE
                  Text(
                    borrow == null
                          ? 'Tambah Peminjaman'
                          : 'Edit Peminjaman',

                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(

                      fontWeight: FontWeight.bold,

                      color:
                      colorScheme.onSurface,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// CONTENT
                  Expanded(

                    child: ListView(

                      children: [

                        /// NAMA SISWA
                        _buildTextField(

                          context: context,

                          controller:
                          namaSiswaController,

                          label: 'Nama Siswa',

                          icon: LucideIcons.user,
                        ),

                        const SizedBox(height: 16),

                        /// KELAS
                        _buildTextField(

                          context: context,

                          controller:
                          kelasController,

                          label: 'Kelas',

                          icon: LucideIcons.school,
                        ),

                        const SizedBox(height: 16),

                        /// TANGGAL PINJAM
                        _buildDateField(

                          context: context,

                          controller:
                          tanggalPinjamController,

                          label: 'Tanggal Pinjam',

                          icon: LucideIcons.calendar,
                        ),

                        const SizedBox(height: 16),

                        /// TANGGAL JATUH TEMPO
                        _buildDateField(

                          context: context,

                          controller:
                          tanggalJatuhTempoController,

                          label:
                          'Tanggal Jatuh Tempo',

                          icon:
                          LucideIcons.calendarClock,
                        ),

                        const SizedBox(height: 24),

                        /// TITLE
                        const Text(

                          'Pilih Buku',

                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// SEARCH BOOK
                        TextField(

                          controller:
                          searchBookController,

                          decoration: InputDecoration(

                            hintText:
                            'Cari buku...',

                            prefixIcon: const Icon(
                              LucideIcons.search,
                            ),

                            border:
                            OutlineInputBorder(

                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                            ),
                          ),

                          onChanged: (value) {

                            setModalState(() {

                              filteredBooks =
                                  books.where((book) {

                                    return book
                                        .judulBuku
                                        .toLowerCase()
                                        .contains(
                                      value
                                          .toLowerCase(),
                                    );

                                  }).toList();
                            });
                          },
                        ),

                        const SizedBox(height: 16),

                        /// LIST BUKU
                        Container(

                          constraints:
                          const BoxConstraints(
                            maxHeight: 260,
                          ),

                          decoration: BoxDecoration(

                            border: Border.all(
                              color:
                              Colors.grey.shade300,
                            ),

                            borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                          ),

                          child: ListView.builder(

                            shrinkWrap: true,

                            physics:
                            const BouncingScrollPhysics(),

                            itemCount:
                            filteredBooks.length,

                            itemBuilder:
                                (context, index) {

                              final book =
                              filteredBooks[index];

                              final stock =
                                  int.tryParse(
                                    book
                                        .stokTersedia
                                        .toString(),
                                  ) ??
                                      0;

                              final alreadySelected =
                              selectedBooks.any(

                                    (item) =>

                                item.idBuku ==
                                    book.idBuku,
                              );

                              return ListTile(

                                leading:
                                CircleAvatar(

                                  backgroundColor:
                                  Colors.indigo
                                      .withOpacity(
                                    0.1,
                                  ),

                                  child: const Icon(
                                    LucideIcons.bookOpen,
                                    color:
                                    Colors.indigo,
                                  ),
                                ),

                                title: Text(
                                  book.judulBuku,
                                ),

                                subtitle: Text(

                                  stock > 0

                                      ? 'Stok: $stock'

                                      : 'Stok Habis',
                                ),

                                trailing:
                                FilledButton(

                                  onPressed:

                                  stock <= 0 ||

                                      alreadySelected

                                      ? null

                                      : () {

                                    setModalState(
                                          () {

                                        selectedBooks
                                            .add(
                                          book,
                                        );
                                      },
                                    );
                                  },

                                  child: Text(

                                    alreadySelected

                                        ? 'Dipilih'

                                        : 'Tambah',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// SELECTED BOOKS
                        if (selectedBooks
                            .isNotEmpty) ...[

                          const Text(

                            'Buku Dipilih',

                            style: TextStyle(

                              fontSize: 16,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Wrap(

                            spacing: 8,

                            runSpacing: 8,

                            children:
                            selectedBooks.map(
                                  (book) {

                                return Chip(

                                  label: Text(
                                    book.judulBuku,
                                  ),

                                  deleteIcon:
                                  const Icon(
                                    LucideIcons.x,
                                    size: 18,
                                  ),

                                  onDeleted: () {

                                    setModalState(
                                          () {

                                        selectedBooks
                                            .removeWhere(

                                              (item) =>

                                          item.idBuku ==
                                              book.idBuku,
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            ).toList(),
                          ),
                        ],

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// ACTION BUTTONS
                  Row(

                    children: [

                      /// BATAL
                      Expanded(

                        child: SizedBox(

                          height: 52,

                          child:
                          OutlinedButton.icon(

                            style:
                            OutlinedButton.styleFrom(

                              foregroundColor:
                              colorScheme.error,

                              side: BorderSide(

                                color: colorScheme
                                    .error
                                    .withOpacity(
                                  0.5,
                                ),
                              ),

                              shape:
                              RoundedRectangleBorder(

                                borderRadius:
                                BorderRadius
                                    .circular(
                                  12,
                                ),
                              ),
                            ),

                            onPressed: () {

                              Navigator.pop(
                                context,
                              );
                            },

                            icon: const Icon(
                              LucideIcons.x,
                              size: 18,
                            ),

                            label: const Text(

                              'Batal',

                              style: TextStyle(
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      /// SIMPAN
                      Expanded(

                        child: SizedBox(

                          height: 52,

                          child:
                          FilledButton.icon(

                            style:
                            FilledButton.styleFrom(

                              shape:
                              RoundedRectangleBorder(

                                borderRadius:
                                BorderRadius
                                    .circular(
                                  12,
                                ),
                              ),
                            ),

                            onPressed: () async {

                              if (namaSiswaController
                                  .text
                                  .isEmpty) {

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  'Nama siswa wajib diisi',

                                  icon: LucideIcons
                                      .alertCircle,

                                  color:
                                  Colors.orange,
                                );

                                return;
                              }

                              if (kelasController
                                  .text
                                  .isEmpty) {

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  'Kelas wajib diisi',

                                  icon: LucideIcons
                                      .alertCircle,

                                  color:
                                  Colors.orange,
                                );

                                return;
                              }

                              if (tanggalPinjamController
                                  .text
                                  .isEmpty) {

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  'Tanggal pinjam wajib diisi',

                                  icon: LucideIcons
                                      .alertCircle,

                                  color:
                                  Colors.orange,
                                );

                                return;
                              }

                              if (tanggalJatuhTempoController
                                  .text
                                  .isEmpty) {

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  'Tanggal jatuh tempo wajib diisi',

                                  icon: LucideIcons
                                      .alertCircle,

                                  color:
                                  Colors.orange,
                                );

                                return;
                              }

                              if (selectedBooks
                                  .isEmpty) {

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  'Pilih minimal 1 buku',

                                  icon: LucideIcons
                                      .alertCircle,

                                  color:
                                  Colors.orange,
                                );

                                return;
                              }

                              final result = borrow == null

                                  ? await borrowController
                                  .addBorrowTransaction(

                                namaSiswa:
                                namaSiswaController.text,

                                kelas:
                                kelasController.text,

                                tanggalPinjam:
                                tanggalPinjamController.text,

                                tanggalJatuhTempo:
                                tanggalJatuhTempoController.text,

                                status: 'Dipinjam',

                                idAdmin: Session.idAdmin!,

                                selectedBooks:
                                selectedBooks,
                              )

                                  : await borrowController
                                  .updateBorrowTransaction(

                                idPeminjaman:
                                borrow.idPeminjaman,

                                namaSiswa:
                                namaSiswaController.text,

                                kelas:
                                kelasController.text,

                                tanggalPinjam:
                                tanggalPinjamController.text,

                                tanggalJatuhTempo:
                                tanggalJatuhTempoController.text,

                                selectedBooks:
                                selectedBooks,
                              );

                              if (result ==
                                  'success') {

                                Navigator.pop(
                                  context,
                                );

                                onSuccess();

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  borrow == null
                                      ? 'Peminjaman berhasil ditambahkan'
                                      : 'Peminjaman berhasil diupdate',

                                  icon: LucideIcons
                                      .checkCircle,

                                  color:
                                  Colors.green,
                                );

                              } else {

                                showAppSnackBar(

                                  context: context,

                                  message:
                                  result,

                                  icon:
                                  LucideIcons
                                      .xCircle,

                                  color:
                                  Colors.red,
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
    },
  );
}

/// TEXTFIELD
Widget _buildTextField({

  required BuildContext context,

  required TextEditingController controller,

  required String label,

  required IconData icon,

}) {

  final colorScheme =
      Theme.of(context).colorScheme;

  return TextField(

    controller: controller,

    decoration: InputDecoration(

      labelText: label,

      prefixIcon: Icon(
        icon,
        size: 20,
      ),

      border: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(12),
      ),

      enabledBorder: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(12),

        borderSide: BorderSide(
          color: colorScheme.outlineVariant,
        ),
      ),

      focusedBorder: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(12),

        borderSide: BorderSide(
          color: colorScheme.primary,
          width: 2,
        ),
      ),
    ),
  );
}

/// DATE FIELD
Widget _buildDateField({

  required BuildContext context,

  required TextEditingController controller,

  required String label,

  required IconData icon,

}) {

  return TextField(

    controller: controller,

    readOnly: true,

    onTap: () async {

      final pickedDate =
      await showDatePicker(

        context: context,

        initialDate: DateTime.now(),

        firstDate: DateTime(2020),

        lastDate: DateTime(2100),
      );

      if (pickedDate != null) {

        controller.text =
        '${pickedDate.year}-'
            '${pickedDate.month.toString().padLeft(2, '0')}-'
            '${pickedDate.day.toString().padLeft(2, '0')}';
      }
    },

    decoration: InputDecoration(

      labelText: label,

      prefixIcon: Icon(
        icon,
        size: 20,
      ),

      border: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(12),
      ),
    ),
  );
}