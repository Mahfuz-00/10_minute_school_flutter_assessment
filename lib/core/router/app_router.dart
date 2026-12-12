import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/pages/notices_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const String notices = '/notices';
  static const String settings = '/settings';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => GoRouter(
  initialLocation: AppRoutes.notices,
  routes: [
    GoRoute(
      path: AppRoutes.notices,
      builder: (context, state) => const NoticesPage(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsPage(),
    ),
  ],
  errorBuilder: (context, state) => const NoticesPage(),
);
