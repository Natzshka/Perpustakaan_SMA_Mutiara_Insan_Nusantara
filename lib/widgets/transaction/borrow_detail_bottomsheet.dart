import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/detailPeminjamanModel.dart';

Future<void> showBorrowDetailBottomSheet({

  required BuildContext context,

  required String borrowerName,

  required String kelas,

  required String borrowDate,

  required String dueDate,

  required String status,

  required List<detailPeminjamanModel> books,

}) async {

  final bool isLate =
      status == 'Terlambat';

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

      return SizedBox(

        height:
        MediaQuery.of(context).size.height *
            0.75,

        child: Padding(

          padding: const EdgeInsets.all(24),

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

              const SizedBox(height: 24),

              /// TITLE
              Row(

                children: [

                  Container(

                    width: 60,
                    height: 60,

                    decoration: BoxDecoration(

                      color: isLate

                          ? Colors.red.withOpacity(0.1)

                          : Colors.indigo.withOpacity(0.1),

                      borderRadius:
                      BorderRadius.circular(18),
                    ),

                    child: Icon(

                      LucideIcons.bookOpen,

                      size: 28,

                      color:
                      isLate
                          ? Colors.red
                          : Colors.indigo,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(

                          borrowerName,

                          style: const TextStyle(

                            fontSize: 20,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(

                          kelas,

                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              /// INFO CARD
              Container(

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(

                  color: Colors.grey.shade50,

                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Column(

                  children: [

                    _buildInfoTile(
                      icon: LucideIcons.calendar,
                      title: 'Tanggal Pinjam',
                      value: borrowDate,
                    ),

                    const SizedBox(height: 16),

                    _buildInfoTile(
                      icon: LucideIcons.calendarClock,
                      title: 'Jatuh Tempo',
                      value: dueDate,
                    ),

                    const SizedBox(height: 16),

                    _buildInfoTile(
                      icon: LucideIcons.badgeCheck,
                      title: 'Status',
                      value: status,
                      valueColor:
                      isLate
                          ? Colors.red
                          : Colors.green,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// DAFTAR BUKU
              const Text(

                'Daftar Buku',

                style: TextStyle(

                  fontSize: 18,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              Expanded(

                child: ListView.separated(

                  itemCount: books.length,

                  separatorBuilder:
                      (_, __) =>
                  const SizedBox(height: 10),

                  itemBuilder: (context, index) {

                    return Container(

                      padding:
                      const EdgeInsets.all(14),

                      decoration: BoxDecoration(

                        borderRadius:
                        BorderRadius.circular(16),

                        border: Border.all(
                          color: Colors.grey.shade200,
                        ),
                      ),

                      child: Row(

                        children: [

                          Container(

                            width: 44,
                            height: 44,

                            decoration: BoxDecoration(

                              color:
                              Colors.indigo.withOpacity(
                                0.1,
                              ),

                              borderRadius:
                              BorderRadius.circular(12),
                            ),

                            child: const Icon(

                              LucideIcons.bookOpen,

                              color: Colors.indigo,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Text(

                                  books[index].judulBuku,

                                  style: const TextStyle(

                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(

                                  'Jumlah: ${books[index].jumlah}',

                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            )
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildInfoTile({

  required IconData icon,

  required String title,

  required String value,

  Color? valueColor,

}) {

  return Row(

    children: [

      Icon(
        icon,
        size: 20,
        color: Colors.indigo,
      ),

      const SizedBox(width: 12),

      Expanded(

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(

              title,

              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 2),

            Text(

              value,

              style: TextStyle(

                fontWeight: FontWeight.bold,

                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}