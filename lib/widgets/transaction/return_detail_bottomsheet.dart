import 'package:flutter/material.dart';

import '../../controllers/borrow_controller.dart';
import '../../core/session.dart';
import '../../models/peminjamanModel.dart';
import '../../models/detailPeminjamanModel.dart';

class ReturnDetailBottomSheet extends StatefulWidget {

  final peminjamanModel borrow;
  final VoidCallback onUpdated;

  const ReturnDetailBottomSheet({
    super.key,
    required this.borrow,
    required this.onUpdated,
  });

  @override
  State<ReturnDetailBottomSheet> createState() => _ReturnDetailBottomSheetState();
}
class _ReturnDetailBottomSheetState extends State<ReturnDetailBottomSheet> {

  late List<detailPeminjamanModel> books;

  final BorrowController controller = BorrowController();

  final adminId =
      Session.idAdmin;

  @override
  void initState() {
    super.initState();

    books = widget.borrow.detailPeminjaman;
  }

  @override
  Widget build(BuildContext context) {
    return Container(

      height:
      MediaQuery
          .of(context)
          .size
          .height * 0.92,

      padding: const EdgeInsets.all(20),

      decoration: const BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// handle
          Center(
            child: Container(
              width: 60,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius:
                BorderRadius.circular(20),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'Detail Peminjaman',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            widget.borrow.namaSiswa,

            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            widget.borrow.kelas,

            style: TextStyle(
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 24),

          const Text(

            'Daftar Buku',

            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Expanded(

            child: ListView.builder(

              itemCount: books.length,

              itemBuilder: (context, index) {
                final item = books[index];

                final isReturned =
                    item.status ==
                        'Dikembalikan';

                return Container(

                  margin:
                  const EdgeInsets.only(
                    bottom: 14,
                  ),

                  padding:
                  const EdgeInsets.all(16),

                  decoration: BoxDecoration(

                    color: Colors.grey.shade50,

                    borderRadius:
                    BorderRadius.circular(18),

                    border: Border.all(
                      color: Colors.grey.shade200,
                    ),
                  ),

                  child: Row(

                    children: [

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(

                              item.judulBuku,

                              style: const TextStyle(
                                fontWeight:
                                FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(item.status),
                          ],
                        ),
                      ),

                      ElevatedButton(

                        onPressed: isReturned
                            ? null
                            : () async {

                          final result =
                          await controller.returnBook(

                            idDetail: item.idDetail,
                            idBuku: item.idBuku,
                            idPeminjaman: item.idPeminjaman,
                            idAdmin: adminId,
                          );

                          if (result == 'success') {

                            /// UPDATE STATUS PEMINJAMAN
                            await controller
                                .updateBorrowStatus(
                              item.idPeminjaman,
                            );


                            setState(() {

                              books[index] =
                                  detailPeminjamanModel(

                                    idDetail: item.idDetail,

                                    idPeminjaman:
                                    item.idPeminjaman,

                                    idBuku:
                                    item.idBuku,

                                    status:
                                    'Dikembalikan',

                                    jumlah:
                                    item.jumlah,

                                    judulBuku:
                                    item.judulBuku,
                                  );
                            });
                            widget.onUpdated();
                          }
                        },

                        child: Text(

                          isReturned
                              ? 'Sudah'
                              : 'Kembalikan',
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}