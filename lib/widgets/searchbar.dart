import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class Searchbar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback? onFilterTap;
  final String hintText;
  const Searchbar({
    super.key,

    required this.controller,
    required this.onChanged,

    this.onFilterTap,

    this.hintText = 'Cari data...',
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(16),

        border: Border.all(
          color: Colors.grey.withOpacity(0.15),
        ),
      ),

      child: Row(
        children: [

          Icon(
            LucideIcons.search,
            color: Colors.grey.shade400,
            size: 20,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: TextField(

              controller: controller,

              onChanged: onChanged,

              decoration: InputDecoration(

                hintText: hintText,

                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 15,
                ),

                border: InputBorder.none,
              ),
            ),
          ),

          IconButton(

            onPressed: onFilterTap,

            icon: Icon(
              LucideIcons.slidersHorizontal,
              color: Colors.grey.shade600,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}