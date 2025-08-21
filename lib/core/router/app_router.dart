import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/kecamatan/presentation/pages/kecamatan_page.dart';
import '../../features/kecamatan/presentation/pages/kecamatan_detail_page.dart';
import '../../features/pengaduan/presentation/pages/pengaduan_page.dart';
import '../../features/statistik/presentation/pages/statistik_page.dart';
import '../../features/peta/presentation/pages/peta_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/kecamatan',
        name: 'kecamatan',
        builder: (context, state) => const KecamatanPage(),
      ),
      GoRoute(
        path: '/kecamatan/:id',
        name: 'kecamatan-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return KecamatanDetailPage(kecamatanId: id);
        },
      ),
      GoRoute(
        path: '/pengaduan',
        name: 'pengaduan',
        builder: (context, state) {
          final filter = state.uri.queryParameters['filter'];
          final status = state.uri.queryParameters['status'];
          final detail = state.uri.queryParameters['detail'];
          return PengaduanPage(
            filter: filter,
            status: status,
            detailId: detail,
          );
        },
      ),
      GoRoute(
        path: '/statistik',
        name: 'statistik',
        builder: (context, state) => const StatistikPage(),
      ),
      GoRoute(
        path: '/peta',
        name: 'peta',
        builder: (context, state) => const PetaPage(),
      ),
    ],
  );
});
