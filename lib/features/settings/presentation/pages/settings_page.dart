import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_flags.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../notices/presentation/providers/notices_controller.dart';
import '../providers/settings_controller.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final flags = ref.watch(debugFlagsProvider);
    final flagsNotifier = ref.watch(debugFlagsProvider.notifier);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    // The switches are mutually exclusive, so applying one can change how the
    // list loads. Reload only when that load behaviour actually changed.
    void applyFlagChange(VoidCallback change) {
      final before = ref.read(debugFlagsProvider);
      change();
      final after = ref.read(debugFlagsProvider);
      if (before.failLoad != after.failLoad ||
          before.returnEmpty != after.returnEmpty) {
        ref.read(noticesControllerProvider.notifier).reload();
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xxl,
        ),
        children: [
          _SectionCard(
            title: context.tr('settings_appearance'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('settings_theme'),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                SegmentedButton<ThemeMode>(
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.system,
                      label: Text(context.tr('settings_theme_system')),
                      icon: const Icon(Icons.brightness_auto_outlined),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      label: Text(context.tr('settings_theme_light')),
                      icon: const Icon(Icons.light_mode_outlined),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      label: Text(context.tr('settings_theme_dark')),
                      icon: const Icon(Icons.dark_mode_outlined),
                    ),
                  ],
                  selected: {settings.themeMode},
                  showSelectedIcon: false,
                  onSelectionChanged: (selection) => ref
                      .read(appSettingsProvider.notifier)
                      .setThemeMode(selection.first),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  context.tr('settings_language'),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                      value: 'en',
                      label: Text(context.tr('settings_language_en')),
                    ),
                    ButtonSegment(
                      value: 'bn',
                      label: Text(context.tr('settings_language_bn')),
                    ),
                  ],
                  selected: {context.locale.languageCode},
                  showSelectedIcon: false,
                  onSelectionChanged: (selection) {
                    final code = selection.first;
                    ref.read(appSettingsProvider.notifier).setLocale(code);
                    context.setLocale(Locale(code));
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _SectionCard(
            title: context.tr('settings_debug'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('settings_debug_hint'),
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.tr('debug_fail_load')),
                  value: flags.failLoad,
                  activeThumbColor: scheme.primary,
                  onChanged: (value) => applyFlagChange(
                    () => flagsNotifier.setFailLoad(value: value),
                  ),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.tr('debug_fail_next_save')),
                  value: flags.failNextSave,
                  activeThumbColor: scheme.primary,
                  onChanged: (value) => applyFlagChange(
                    () => flagsNotifier.setFailNextSave(value: value),
                  ),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.tr('debug_return_empty')),
                  value: flags.returnEmpty,
                  activeThumbColor: scheme.primary,
                  onChanged: (value) => applyFlagChange(
                    () => flagsNotifier.setReturnEmpty(value: value),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                FilledButton.tonalIcon(
                  onPressed: () =>
                      ref.read(noticesControllerProvider.notifier).reload(),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(context.tr('debug_reload')),
                ),
                const SizedBox(height: AppSpacing.sm),
                FilledButton.tonalIcon(
                  onPressed: () async {
                    await ref
                        .read(noticesRepositoryProvider)
                        .clearSavedReadState();
                    await ref.read(mockNoticesApiProvider).resetReadFlags();
                    await ref.read(noticesControllerProvider.notifier).reload();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(content: Text(context.tr('debug_reset_done'))),
                      );
                  },
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: Text(context.tr('debug_reset_read_state')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              letterSpacing: 0.8,
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}
