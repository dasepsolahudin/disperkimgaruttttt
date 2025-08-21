import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

class DashboardSidebar extends StatefulWidget {
  const DashboardSidebar({super.key});

  @override
  State<DashboardSidebar> createState() => _DashboardSidebarState();
}

class _DashboardSidebarState extends State<DashboardSidebar> {
  final List<String> _expandedItems = [];

  final List<MenuItem> _menuItems = [
    MenuItem(
      title: 'Dashboard',
      icon: LucideIcons.layoutDashboard,
      route: '/',
    ),
    MenuItem(
      title: 'Penyelenggaraan Perumahan',
      icon: LucideIcons.home,
      route: '/penyelenggaraan-perumahan',
    ),
    MenuItem(
      title: 'Penataan Kawasan',
      icon: LucideIcons.building,
      route: '/penataan-kawasan',
    ),
    MenuItem(
      title: 'PSU & Infrastruktur',
      icon: LucideIcons.construction,
      route: '/psu-infrastruktur',
    ),
    MenuItem(
      title: 'Pengawasan & Pengendalian',
      icon: LucideIcons.clipboardList,
      route: '/pengawasan-pengendalian',
    ),
    MenuItem(
      title: 'Perizinan',
      icon: LucideIcons.fileText,
      route: '/perizinan',
    ),
    MenuItem(
      title: 'Informasi',
      icon: LucideIcons.info,
      route: '/informasi',
      badge: '5',
    ),
    MenuItem(
      title: 'Pengaduan Rutilahu',
      icon: LucideIcons.alertTriangle,
      route: '/pengaduan',
      badge: '23',
    ),
    MenuItem(
      title: 'Data Kecamatan',
      icon: LucideIcons.mapPin,
      route: '/kecamatan',
      submenu: [
        SubMenuItem(title: 'Tarogong Kidul', route: '/kecamatan/tarogong-kidul'),
        SubMenuItem(title: 'Garut Kota', route: '/kecamatan/garut-kota'),
        SubMenuItem(title: 'Karangpawitan', route: '/kecamatan/karangpawitan'),
        SubMenuItem(title: 'Leles', route: '/kecamatan/leles'),
        SubMenuItem(title: 'Banyuresmi', route: '/kecamatan/banyuresmi'),
      ],
    ),
    MenuItem(
      title: 'Statistik & Laporan',
      icon: LucideIcons.barChart4,
      route: '/statistik',
    ),
    MenuItem(
      title: 'Peta Sebaran',
      icon: LucideIcons.mapPin,
      route: '/peta',
    ),
    MenuItem(
      title: 'Manajemen Data',
      icon: LucideIcons.wrench,
      route: '/manajemen',
    ),
    MenuItem(
      title: 'Pengguna',
      icon: LucideIcons.users,
      route: '/pengguna',
    ),
    MenuItem(
      title: 'Pengaturan',
      icon: LucideIcons.settings,
      route: '/pengaturan',
    ),
  ];

  void _toggleExpanded(String title) {
    setState(() {
      if (_expandedItems.contains(title)) {
        _expandedItems.remove(title);
      } else {
        _expandedItems.add(title);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.path;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          right: BorderSide(
            color: Theme.of(context).colorScheme.outline,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Logo Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  LucideIcons.building2,
                  size: 24,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Disperkim Kab Garut',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontFamily: 'Geist',
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        'Kab. Garut',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontFamily: 'Manrope',
                              color: Theme.of(context).colorScheme.onSurface.withAlpha(179), // Fixed opacity
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Navigation Menu
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _menuItems.length,
              itemBuilder: (context, index) {
                final item = _menuItems[index];
                final isActive = currentRoute == item.route;
                final isExpanded = _expandedItems.contains(item.title);

                return Column(
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          if (item.submenu != null) {
                            _toggleExpanded(item.title);
                          } else {
                            context.go(item.route);
                          }
                        },
                        borderRadius: BorderRadius.circular(6),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isActive
                                ? Theme.of(context).colorScheme.secondary.withAlpha(26) // Fixed opacity
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                item.icon,
                                size: 16,
                                color: isActive
                                    ? Theme.of(context).colorScheme.secondary
                                    : Theme.of(context).colorScheme.onSurface,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontFamily: 'Manrope',
                                        color: isActive
                                            ? Theme.of(context)
                                                .colorScheme
                                                .secondary
                                            : Theme.of(context)
                                                .colorScheme
                                                .onSurface,
                                        fontWeight: isActive
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                ),
                              ),
                              if (item.badge != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.error,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    item.badge!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onError,
                                          fontSize: 10,
                                        ),
                                  ),
                                ),
                              if (item.submenu != null)
                                AnimatedRotation(
                                  turns: isExpanded ? 0.25 : 0,
                                  duration: const Duration(milliseconds: 200),
                                  child: Icon(
                                    LucideIcons.chevronRight,
                                    size: 16,
                                    color: Theme.of(context).colorScheme.onSurface.withAlpha(153), // Fixed opacity
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Submenu
                    if (item.submenu != null && isExpanded)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 24, top: 4),
                          child: Column(
                            children: item.submenu!.map((subItem) {
                              final isSubActive = currentRoute == subItem.route;
                              return Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => context.go(subItem.route),
                                  borderRadius: BorderRadius.circular(4),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    child: Text(
                                      subItem.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontFamily: 'Manrope',
                                            color: isSubActive
                                                ? Theme.of(context)
                                                    .colorScheme
                                                    .secondary
                                                : Theme.of(context)
                                                    .colorScheme
                                                    .onSurface
                                                    .withAlpha(204), // Fixed opacity
                                            fontWeight: isSubActive
                                                ? FontWeight.w500
                                                : FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),

                    const SizedBox(height: 4),
                  ],
                );
              },
            ),
          ),

          // Quick Stats
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withAlpha(26), // Fixed opacity
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ringkasan Hari Ini',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontFamily: 'Geist',
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 8),
                _buildStatRow(context, 'Pengaduan Baru', '12'),
                _buildStatRow(context, 'Dalam Proses', '34'),
                _buildStatRow(context, 'Selesai', '8'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontFamily: 'Manrope',
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(179), // Fixed opacity
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}

class MenuItem {
  final String title;
  final IconData icon;
  final String route;
  final String? badge;
  final List<SubMenuItem>? submenu;

  MenuItem({
    required this.title,
    required this.icon,
    required this.route,
    this.badge,
    this.submenu,
  });
}

class SubMenuItem {
  final String title;
  final String route;

  SubMenuItem({
    required this.title,
    required this.route,
  });
}
