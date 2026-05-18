import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class AppClockCard extends StatefulWidget {
  const AppClockCard({super.key});

  @override
  State<AppClockCard> createState() =>
      _AppClockCardState();
}

class _AppClockCardState
    extends State<AppClockCard> {

  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();

    initializeDateFormatting('id_ID');

    Timer.periodic(

      const Duration(seconds: 1),

          (timer) {

        setState(() {
          now = DateTime.now();
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final colorScheme =
        Theme.of(context).colorScheme;

    final jam = DateFormat(
      'HH:mm',
      'id_ID',
    ).format(now);

    final tanggal = DateFormat(
      'EEEE, dd MMMM yyyy',
      'id_ID',
    ).format(now);

    return Container(

      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [

          Text(

            jam,

            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: colorScheme.primary,
            ),
          ),

          const SizedBox(height: 4),

          Text(

            tanggal,

            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}