import 'package:flutter/material.dart';
import '../utils/responsive.dart';

class DashboardTopBar extends StatelessWidget {
  final bool showTitle;
  const DashboardTopBar({super.key, this.showTitle = true});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Row(
      children: [
        if (showTitle) ...[
          const Text('Home',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(width: 20),
        ],
        Expanded(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2)),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.textGrey),
                const SizedBox(width: 8),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                        border: InputBorder.none, hintText: 'Search'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        if (!isMobile) ...[
          _iconButton(Icons.mail_outline_rounded),
          const SizedBox(width: 8),
          _iconButton(Icons.notifications_none_rounded),
          const SizedBox(width: 8),
          _iconButton(Icons.power_settings_new_rounded),
          const SizedBox(width: 12),
        ],
        const CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.primary,
          child: Icon(Icons.person, color: Colors.white),
        ),
      ],
    );
  }

  Widget _iconButton(IconData icon) => Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: Colors.black54),
      );
}
