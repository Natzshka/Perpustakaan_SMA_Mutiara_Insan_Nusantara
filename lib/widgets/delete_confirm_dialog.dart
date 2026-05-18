import 'package:flutter/material.dart';

Future<bool?> showDeleteDialog({

  required BuildContext context,
  required String title,
  required String message,

}) {

  return showDialog<bool>(

    context: context,

    builder: (context) {

      return AlertDialog(

        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(24),
        ),

        title: Text(title),

        content: Text(
          message,
          style: const TextStyle(
            fontSize: 17,
          ),
        ),

        actions: [

          TextButton(

            onPressed: () {

              Navigator.pop(
                context,
                false,
              );
            },

            child: const Text(
              'Batal',
            ),
          ),

          FilledButton(

            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            onPressed: () {

              Navigator.pop(
                context,
                true,
              );
            },

            child: const Text(
              'Hapus',
            ),
          ),
        ],
      );
    },
  );
}