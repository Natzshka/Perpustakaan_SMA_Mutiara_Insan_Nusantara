import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AppFab extends StatelessWidget {

  final VoidCallback onPressed;

  const AppFab({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 70),
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: const Color(0xFF5A5CE5),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(
          LucideIcons.plus,
          color: Colors.white,
        ),
      ),
    );
  }
}