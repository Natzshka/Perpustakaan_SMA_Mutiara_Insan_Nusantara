import 'package:flutter/material.dart';

void showAppSnackBar({
  required BuildContext context,
  required String message,
  required IconData icon ,
  required Color color,
}) {

  ScaffoldMessenger.of(context).showSnackBar(

    SnackBar(
      duration: const Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(
        bottom: 5,
        left: 16,
        right: 16,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      content: Row(
        children: [

          Icon(
            icon,
            color: color,
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}