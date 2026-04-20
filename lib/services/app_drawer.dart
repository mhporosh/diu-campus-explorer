import 'package:flutter/material.dart';

import 'app_routes.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: [Colors.blue.shade800, Colors.cyan.shade700],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white24,
                    child: Icon(
                      Icons.explore,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DIU Campus Explorer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Navigate your campus easily',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                children: [
                  const _SectionLabel(title: 'Navigation'),
                  const SizedBox(height: 8),
                  _drawerItem(
                    context,
                    routeName: AppRoutes.home,
                    title: 'Home',
                    icon: Icons.home_rounded,
                  ),
                  _drawerItem(
                    context,
                    routeName: AppRoutes.students,
                    title: 'Students',
                    icon: Icons.groups_rounded,
                  ),
                  _drawerItem(
                    context,
                    routeName: AppRoutes.about,
                    title: 'About Us',
                    icon: Icons.info_rounded,
                  ),
                  const SizedBox(height: 8),
                  const Divider(height: 24),
                  const _SectionLabel(title: 'Preferences'),
                  const SizedBox(height: 8),
                  _drawerItem(
                    context,
                    routeName: AppRoutes.settings,
                    title: 'Settings',
                    icon: Icons.tune_rounded,
                  ),
                  _drawerItem(
                    context,
                    routeName: AppRoutes.logout,
                    title: 'Logout',
                    icon: Icons.logout_rounded,
                    destructive: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required String routeName,
    required String title,
    required IconData icon,
    bool destructive = false,
  }) {
    final bool selected = currentRoute == routeName;
    final Color activeColor = destructive ? Colors.red.shade700 : Colors.indigo;

    return ListTile(
      leading: Icon(icon, color: selected ? activeColor : Colors.blueGrey.shade700),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          color: selected ? activeColor : Colors.blueGrey.shade800,
        ),
      ),
      selected: selected,
      selectedTileColor: (destructive ? Colors.red : Colors.indigo).withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      trailing: selected
          ? Icon(
              Icons.chevron_right,
              color: activeColor,
            )
          : null,
      onTap: () {
        Navigator.pop(context);
        if (currentRoute == routeName) {
          return;
        }
        Navigator.pushReplacementNamed(context, routeName);
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
          color: Colors.blueGrey.shade600,
        ),
      ),
    );
  }
}
