/// Package imports
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Widget imports
import '../../widgets/clock_card.dart';
import '../../widgets/delete_confirm_dialog.dart';
import '../../widgets/searchbar.dart';
import '../../widgets/fab.dart';
import '../../widgets/visit_card.dart';

/// Logic imports
import '../../controllers/log_kunjungan_controller.dart';
import '../../models/logKunjunganModel.dart';
import '../../core/session.dart';

class VisitScreen extends StatefulWidget {
  const VisitScreen({super.key});

  @override
  State<VisitScreen> createState() => _VisitScreenState();
}
  class _VisitScreenState extends State<VisitScreen> {

    /// SEARCH
    final TextEditingController searchController =
    TextEditingController();

    List<logKunjunganModel> filteredVisits = [];

    /// CONTROLLER
    final VisitController visitController =
    VisitController();

    List<logKunjunganModel> visits = [];

    bool isLoading = true;

    DateTime? selectedDate;

    @override
    void initState() {
      super.initState();

      loadVisits();
    }

    Future<void> loadVisits() async {
      final result = await visitController.getVisitsToday();

      setState(() {
        visits = result;
        filteredVisits = result; // tetap boleh, tapi sudah "today only"
        isLoading = false;
      });
    }

    void searchVisit(String keyword) {

      final query =
      keyword.toLowerCase();

      setState(() {

        filteredVisits =
            visits.where((visit) {

              return

                visit.namaSiswa
                    .toLowerCase()
                    .contains(query)

                    ||

                    visit.kelas
                        .toLowerCase()
                        .contains(query)

                    ||

                    visit.keperluan
                        .toLowerCase()
                        .contains(query);

            }).toList();
      });
    }

    Future<void> pickDateFilter() async {

      final picked = await showDatePicker(
        context: context,

        initialDate: selectedDate ?? DateTime.now(),

        firstDate: DateTime(2020),

        lastDate: DateTime(2030),

        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.indigo,
                onPrimary: Colors.white,
                surface: Colors.white,
              ),
            ),
            child: child!,
          );
        },
      );

      if (picked != null) {

        setState(() {
          selectedDate = picked;
        });

        applyDateFilter();
      }
    }

    Future<void> applyDateFilter() async {
      if (selectedDate == null) {
        loadVisits();
        return;
      }

      final selectedString =
          "${selectedDate!.year.toString().padLeft(4, '0')}-"
          "${selectedDate!.month.toString().padLeft(2, '0')}-"
          "${selectedDate!.day.toString().padLeft(2, '0')}";

      final result =
      await visitController.getVisitsByDate(selectedString);

      setState(() {
        filteredVisits = result;
      });
    }

    Future<void> showAddVisitDialog() async {

      final namaController =
      TextEditingController();

      final kelasController =
      TextEditingController();

      final keperluanController =
      TextEditingController();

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

                    const Text(
                      'Tambah Kunjungan',
                      style: TextStyle(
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
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(18),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// KEPERLUAN
                    TextField(
                      controller:
                      keperluanController,

                      decoration: InputDecoration(
                        labelText: 'Keperluan',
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
                                  borderRadius: BorderRadius.circular(18),
                                ),

                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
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

                                elevation: 1,

                                shadowColor: Colors.black12,

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),

                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              onPressed: () {
                                visitController.addVisit(
                                  namaSiswa: namaController.text,
                                  kelas: kelasController.text,
                                  keperluan: keperluanController.text,
                                  idAdmin: Session.idAdmin!,
                                ).then((result) {

                                  if(result == 'success') {

                                    Navigator.pop(context);

                                    loadVisits();

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(

                                      const SnackBar(
                                        content: Text(
                                          'Kunjungan berhasil ditambahkan',
                                        ),
                                      ),
                                    );

                                  } else {

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(

                                      SnackBar(
                                        content: Text(result),
                                      ),
                                    );
                                  }
                                });
                              },

                              child: const Text(
                                'Simpan',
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

    Future<void> showEditVisitDialog(
        logKunjunganModel visit,
        ) async {

      final namaController =
      TextEditingController(
        text: visit.namaSiswa,
      );

      final kelasController =
      TextEditingController(
        text: visit.kelas,
      );

      final keperluanController =
      TextEditingController(
        text: visit.keperluan,
      );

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

            height:
            MediaQuery.of(context)
                .size
                .height * 0.95,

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

                  const Text(

                    'Edit Kunjungan',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  TextField(

                    controller: namaController,

                    decoration: InputDecoration(

                      labelText: 'Nama Siswa',

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(

                    controller: kelasController,

                    decoration: InputDecoration(

                      labelText: 'Kelas',

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(

                    controller:
                    keperluanController,

                    decoration: InputDecoration(

                      labelText: 'Keperluan',

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                    ),
                  ),

                  const Spacer(),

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
                                borderRadius: BorderRadius.circular(18),
                              ),

                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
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

                              elevation: 1,

                              shadowColor: Colors.black12,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),

                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            onPressed: () async {

                              final result =
                              await visitController
                                  .updateVisit(

                                idKunjungan:
                                visit.idKunjungan,

                                namaSiswa:
                                namaController.text,

                                kelas:
                                kelasController.text,

                                keperluan:
                                keperluanController.text,
                              );

                              if(result == 'success') {

                                Navigator.pop(context);

                                loadVisits();

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(

                                  const SnackBar(

                                    content: Text(
                                      'Kunjungan berhasil diupdate',
                                    ),
                                  ),
                                );

                              } else {

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(

                                  SnackBar(
                                    content: Text(result),
                                  ),
                                );
                              }
                            },

                            child: const Text(
                              'Update',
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

  @override
  Widget build(BuildContext context) {

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      floatingActionButton: AppFab(
        onPressed: () {
          showAddVisitDialog();
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: 20,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 20),

              /// SEARCH BAR
              Searchbar(
                controller: searchController,
                onChanged: searchVisit,
                onFilterTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return Container(

                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Filter Data',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 24),

                            ListTile(
                              leading: const Icon(
                                LucideIcons.clock3,
                              ),
                              title: const Text(
                                'Urutkan Terbaru',
                              ),

                              onTap: () {
                                setState(() {
                                  filteredVisits.sort(
                                        (a, b) =>
                                        b.idKunjungan.compareTo(
                                          a.idKunjungan,
                                        ),
                                  );
                                });

                                Navigator.pop(context);
                              },
                            ),

                            ListTile(
                              leading: const Icon(
                                LucideIcons.arrowUpAZ,
                              ),
                              title: const Text(
                                'Urutkan Nama A-Z',
                              ),

                              onTap: () {
                                setState(() {
                                  filteredVisits.sort(
                                        (a, b) =>
                                        a.namaSiswa.compareTo(
                                          b.namaSiswa,
                                        ),
                                  );
                                });

                                Navigator.pop(context);
                              },
                            ),

                            ListTile(
                              leading: const Icon(
                                LucideIcons.calendar,
                              ),
                              title: const Text(
                                'Pilih Tanggal',
                              ),

                              onTap: () {
                                Navigator.pop(context);
                                Future.delayed(const Duration(milliseconds: 150), () {
                                  pickDateFilter();
                                });
                              },
                            ),

                            ListTile(
                              leading: const Icon(LucideIcons.refreshCcw),
                              title: const Text('Reset Filter'),
                              onTap: () {
                                setState(() {
                                  selectedDate = null;
                                  filteredVisits = visits;
                                });
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: 24),

              /// TITLE SECTION
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Hari Ini',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2041),
                    ),
                  ),
                  Text(
                    '${filteredVisits.length} Kunjungan',
                    style: TextStyle(
                      color: const Color(0xFF5A5CE5),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// VISIT LIST
              isLoading
                  ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              )

                  : filteredVisits.isEmpty

                  ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Belum ada data kunjungan',
                    style: TextStyle(
                      color: Colors.indigo,
                      fontSize: 18,
                    ),
                  ),
                ),
              )

                  : Column(

                children: filteredVisits.map((visit) {

                  return Padding(

                    padding: const EdgeInsets.only(
                      bottom: 14,
                    ),

                    child: VisitCard(
                      visit: visit,
                      onEdit: () => showEditVisitDialog(visit),
                      onDelete: () async {
                        final confirm = await showDeleteDialog(
                          context: context,
                          title: 'Hapus Kunjungan',
                          message: 'Yakin ingin menghapus data ${visit.namaSiswa}?',
                        );

                        if (confirm == true) {
                          await visitController.deleteVisit(visit.idKunjungan);
                          loadVisits();

                          ScaffoldMessenger.of(context)
                              .showSnackBar(

                            const SnackBar(
                              content: Text(
                                'Data berhasil dihapus',
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  );

                }).toList(),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}