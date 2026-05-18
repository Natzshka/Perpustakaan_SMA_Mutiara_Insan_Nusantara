import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/logKunjunganModel.dart';

class VisitCard extends StatelessWidget {
  final logKunjunganModel visit;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const VisitCard({
    super.key,
    required this.visit,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildAvatar(),

          const SizedBox(width: 14),

          _buildContent(),

          const SizedBox(width: 10),

          _buildActions(),
        ],
      ),
    );
  }

  // ================= AVATAR =================
  Widget _buildAvatar() {
    return const CircleAvatar(
      radius: 24,
      backgroundColor: Color(0xFFE8ECFF),
      child: Icon(
        LucideIcons.user,
        color: Color(0xFF5A5CE5),
        size: 26,
      ),
    );
  }

  // ================= CONTENT =================
  Widget _buildContent() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            visit.namaSiswa,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF17153A),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "${visit.kelas} • ${visit.keperluan}",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // ================= ACTIONS =================
  Widget _buildActions() {
    return Column(
      children: [
        Text(
          visit.jamMasuk.length >= 5
              ? visit.jamMasuk.substring(0, 5)
              : visit.jamMasuk,
          style: TextStyle(
            color: Colors.grey.shade800,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            _iconButton(
              icon: LucideIcons.pencil,
              color: Colors.indigo,
              onTap: onEdit,
            ),
            const SizedBox(width: 10),
            _iconButton(
              icon: LucideIcons.trash2,
              color: Colors.red,
              onTap: onDelete,
            ),
          ],
        ),
      ],
    );
  }

  Widget _iconButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        icon,
        color: color,
        size: 22,
      ),
    );
  }
}