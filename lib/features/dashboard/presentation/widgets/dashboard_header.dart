import 'package:disperkim_kab_garut/features/dashboard/presentation/widgets/dashboard_sidebar.dart';
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENAR
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.95),
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              // Left Section
              Row(
                children: [
                  // Mobile Sidebar Toggle
                  if (MediaQuery.of(context).size.width < 768)
                    IconButton(
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                      icon: const Icon(LucideIcons.menu, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ),
                  
                  // Desktop Logo
                  if (MediaQuery.of(context).size.width >= 768) ...[
                    Icon(
                      LucideIcons.building2,
                      size: 24,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Disperkim Kab Garut', // updated Flutter header title
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontFamily: 'Geist',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Kabupaten Garut',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontFamily: 'Manrope',
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
              
              // Center Section - Search (Desktop only)
              if (MediaQuery.of(context).size.width >= 768) ...[
                const SizedBox(width: 16),
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari pengaduan, kecamatan, atau data...',
                        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontFamily: 'Manrope',
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        ),
                        prefixIcon: Icon(
                          LucideIcons.search,
                          size: 16,
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor: Theme.of(context).colorScheme.surface,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontFamily: 'Manrope',
                      ),
                    ),
                  ),
                ),
              ],
              
              const Spacer(),
              
              // Right Section
              Row(
                children: [
                  // Notifications
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          // Handle notifications
                        },
                        icon: const Icon(LucideIcons.bell, size: 20),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.transparent,
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.error,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '5',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: Theme.of(context).colorScheme.onError,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(width: 8),
                  
                  // User Profile
                  IconButton(
                    onPressed: () {
                      // Handle user profile
                    },
                    icon: const Icon(LucideIcons.user, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MobileSidebar extends StatelessWidget {
  const MobileSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: const DashboardSidebar(),
    );
  }
}
