import 'package:flutter/material.dart';
import '../utils/responsive.dart';

class SidebarItem {
  final IconData icon;
  final String label;
  const SidebarItem(this.icon, this.label);
}

const sidebarItems = [
  SidebarItem(Icons.home_rounded, 'Home'),
  SidebarItem(Icons.groups_rounded, 'Employees'),
  SidebarItem(Icons.event_available_rounded, 'Attendance'),
  SidebarItem(Icons.summarize_rounded, 'Summary'),
  SidebarItem(Icons.info_outline_rounded, 'Information'),
];

class Sidebar extends StatefulWidget {
  final bool isRail; // compact icon-only mode for tablet
  const Sidebar({super.key, this.isRail = false});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  int selected = 0;
  bool workspacesOpen = true;

  @override
  Widget build(BuildContext context) {
    final railMode = widget.isRail;
    return Container(
      width: railMode ? 84 : 250,
      color: AppColors.sidebar,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              railMode ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            // Logo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: railMode
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.auto_awesome,
                        color: Colors.white, size: 20),
                  ),
                  if (!railMode) ...[
                    const SizedBox(width: 10),
                    const Text('Adstacks',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ]
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Profile
            const CircleAvatar(
              radius: 28,
              backgroundColor: Color(0xFFEDEBFF),
              child: Icon(Icons.person, color: AppColors.primary, size: 30),
            ),
            if (!railMode) ...[
              const SizedBox(height: 8),
              const Text('Pooja Mishra',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDEBFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Admin',
                    style: TextStyle(fontSize: 12, color: AppColors.primary)),
              ),
            ],
            const SizedBox(height: 24),
            // Nav items
            ...List.generate(sidebarItems.length, (i) {
              final item = sidebarItems[i];
              final isSel = selected == i;
              return Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 4),
                child: Material(
                  color: isSel ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => selected = i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      child: Row(
                        mainAxisAlignment: railMode
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.start,
                        children: [
                          Icon(item.icon,
                              size: 20,
                              color: isSel ? Colors.white : Colors.black54),
                          if (!railMode) ...[
                            const SizedBox(width: 12),
                            Text(item.label,
                                style: TextStyle(
                                    color:
                                        isSel ? Colors.white : Colors.black87,
                                    fontWeight: FontWeight.w500)),
                          ]
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            if (!railMode)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: InkWell(
                  onTap: () => setState(() => workspacesOpen = !workspacesOpen),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('WORKSPACES',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textGrey)),
                      Icon(
                          workspacesOpen
                              ? Icons.keyboard_arrow_up
                              : Icons.add,
                          size: 18,
                          color: AppColors.textGrey),
                    ],
                  ),
                ),
              ),
            if (workspacesOpen && !railMode) ...[
              const SizedBox(height: 8),
              _workspaceTile('Adstacks'),
              _workspaceTile('Finance'),
            ],
            const SizedBox(height: 30),
            _bottomTile(Icons.settings, 'Setting', railMode),
            _bottomTile(Icons.logout, 'Logout', railMode),
          ],
        ),
      ),
    );
  }

  Widget _workspaceTile(String name) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        child: Row(
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
            const Spacer(),
            const Icon(Icons.keyboard_arrow_down,
                size: 18, color: AppColors.textGrey),
          ],
        ),
      );

  Widget _bottomTile(IconData icon, String label, bool railMode) => Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          mainAxisAlignment:
              railMode ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: Colors.black54),
            if (!railMode) ...[
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(color: Colors.black87)),
            ]
          ],
        ),
      );
}
