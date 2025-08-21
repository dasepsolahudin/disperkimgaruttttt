import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/kecamatan/presentation/pages/kecamatan_page.dart';
import 'features/kecamatan/presentation/pages/kecamatan_detail_page.dart';
import 'features/pengaduan/presentation/pages/pengaduan_page.dart';
import 'features/statistik/presentation/pages/statistik_page.dart';
import 'features/peta/presentation/pages/peta_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  runApp(
    const ProviderScope(
      child: DinasPerumahanApp(),
    ),
  );
}

class DinasPerumahanApp extends ConsumerWidget {
  const DinasPerumahanApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'Dashboard Disperkim Kab Garut', // updated Flutter app title
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
