import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/pages/notices_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../motion/app_motion.dart';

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
      pageBuilder: (context, state) => CustomTransitionPage<void>(
        key: state.pageKey,
        child: const SettingsPage(),
        transitionDuration: AppMotion.route,
        reverseTransitionDuration: AppMotion.route,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: AppMotion.standard,
            reverseCurve: Curves.easeInCubic,
          );

          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.12, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    ),
  ],
  errorBuilder: (context, state) => const NoticesPage(),
);
