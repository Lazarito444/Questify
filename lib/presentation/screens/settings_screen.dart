import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questify/domain/enums/backup_mode.dart';
import 'package:questify/presentation/i18n/translations.g.dart';
import 'package:questify/presentation/providers/app_settings_controller.dart';
import 'package:questify/presentation/providers/backup_controller.dart';
import 'package:questify/presentation/providers/reminder_controller.dart';
import 'package:questify/presentation/questify_ui.dart';
import 'package:questify/presentation/widgets/error_snackbar.dart';

/// Settings screen (PNG 11): theme, language, backup export/import.
/// Every write goes through controllers; this widget only renders and calls.
class SettingsScreen extends ConsumerWidget {
  /// Creates the Settings screen.
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final settings = ref.watch(appSettingsControllerProvider);
    final settingsController = ref.read(appSettingsControllerProvider.notifier);
    final mode = ref.watch(importModeControllerProvider);
    final modeController = ref.read(importModeControllerProvider.notifier);
    final backup = ref.read(backupControllerProvider);
    final reminder = ref.read(reminderControllerProvider);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: QuestifyCircleButton(icon: QuestifyIcons.back, semanticLabel: t.settings.back, onPressed: () => Navigator.of(context).pop()),
        ),
        title: Text(t.settings.title),
      ),
      body: settings.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('$error')),
        data: (data) => ListView(
          padding: QuestifySpace.screen,
          children: [
            Text(t.settings.theme, style: QuestifyText.section.copyWith(color: questify.text)),
            const SizedBox(height: 10),
            QuestifySegmented<ThemeMode>(
              semanticLabel: t.settings.theme,
              segments: [
                QuestifySegment(ThemeMode.light, t.settings.light, icon: QuestifyIcons.sun),
                QuestifySegment(ThemeMode.dark, t.settings.dark, icon: QuestifyIcons.moon),
                QuestifySegment(ThemeMode.system, t.settings.system, icon: QuestifyIcons.device),
              ],
              selected: _themeModeOf(data.themeMode),
              onChanged: (mode) => settingsController.setThemeMode(mode.name),
            ),
            const SizedBox(height: 20),
            Text(t.settings.language, style: QuestifyText.section.copyWith(color: questify.text)),
            const SizedBox(height: 10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _showLanguageSheet(context, data.localeCode),
              child: QuestifyCard(
                child: Row(
                  children: [
                    const QuestifyIcon(QuestifyIcons.globe, size: 22, color: QuestifyColors.violetText, strokeWidth: 2.2),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(_languageLabel(t, data.localeCode), style: QuestifyText.label.copyWith(color: questify.text)),
                    ),
                    QuestifyIcon(QuestifyIcons.chevronDown, size: 20, color: questify.muted, strokeWidth: 2.6),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.settings.freezeCharges(count: data.freezeCharges),
              style: QuestifyText.caption.copyWith(color: questify.muted),
            ),
            const SizedBox(height: 24),
            Text(t.settings.reminder, style: QuestifyText.section.copyWith(color: questify.text)),
            const SizedBox(height: 12),
            QuestifyCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const QuestifyIconTile(icon: QuestifyIcons.flame, tone: QuestifyTone.orange, size: 44, iconSize: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.settings.reminder, style: QuestifyText.cardTitle.copyWith(color: questify.text)),
                            Text(
                              t.settings.reminderBody(time: _formatTime(data.notificationHour, data.notificationMinute)),
                              style: QuestifyText.caption.copyWith(color: questify.muted),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: data.notificationsEnabled,
                        onChanged: (enabled) async {
                          final result = await reminder.setEnabled(enabled, t);
                          if (result.isFailure && context.mounted) showAppError(context, result.error!);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Text(t.settings.reminderTime, style: QuestifyText.label.copyWith(color: questify.text)),
                      ),
                      QuestifyButton(
                        label: _formatTime(data.notificationHour, data.notificationMinute),
                        size: QuestifyButtonSize.small,
                        variant: QuestifyButtonVariant.secondary,
                        expand: false,
                        onPressed: data.notificationsEnabled
                            ? () async {
                                final picked = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay(hour: data.notificationHour, minute: data.notificationMinute),
                                );
                                if (picked != null) await reminder.setTime(picked.hour, picked.minute, t);
                              }
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  QuestifyButton(
                    label: t.settings.openNotificationSettings,
                    variant: QuestifyButtonVariant.secondary,
                    onPressed: reminder.openOsNotificationSettings,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(t.settings.yourData, style: QuestifyText.section.copyWith(color: questify.text)),
            const SizedBox(height: 12),
            QuestifyCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const QuestifyIconTile(icon: QuestifyIcons.upload, tone: QuestifyTone.violet, size: 44, iconSize: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.settings.export, style: QuestifyText.cardTitle.copyWith(color: questify.text)),
                            Text(
                              data.lastExportedAt == null
                                  ? t.settings.neverExported
                                  : t.settings.lastExport(
                                      date: DateFormat.yMMMd(LocaleSettings.currentLocale.languageCode).format(data.lastExportedAt!.toLocal()),
                                    ),
                              style: QuestifyText.caption.copyWith(color: questify.muted),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(t.settings.exportBody, style: QuestifyText.caption.copyWith(color: questify.muted, fontSize: 14, height: 1.35)),
                  const SizedBox(height: 14),
                  QuestifyButton(
                    label: t.settings.exportButton,
                    onPressed: () async {
                      final result = await backup.exportBackup();
                      if (!context.mounted) return;
                      if (result.isSuccess) {
                        showAppMessage(context, t.settings.exportDone);
                      } else if (result.error?.params['cancelled'] != true) {
                        showAppMessage(context, t.settings.exportFailed);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            QuestifyCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const QuestifyIconTile(icon: QuestifyIcons.download, tone: QuestifyTone.blue, size: 44, iconSize: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.settings.import, style: QuestifyText.cardTitle.copyWith(color: questify.text)),
                            Text(t.settings.importSubtitle, style: QuestifyText.caption.copyWith(color: questify.muted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  QuestifySegmented<BackupMode>(
                    semanticLabel: t.settings.importSubtitle,
                    segments: [
                      QuestifySegment(BackupMode.merge, t.settings.merge),
                      QuestifySegment(BackupMode.replace, t.settings.replaceAll),
                    ],
                    selected: mode,
                    onChanged: modeController.setMode,
                  ),
                  const SizedBox(height: 12),
                  Text(mode == BackupMode.merge ? t.settings.mergeHint : t.settings.replaceHint, style: QuestifyText.caption.copyWith(color: questify.muted, fontSize: 14, height: 1.35)),
                  const SizedBox(height: 14),
                  QuestifyButton(
                    label: t.settings.chooseFile,
                    variant: QuestifyButtonVariant.secondary,
                    onPressed: () async {
                      final result = await backup.importBackup(mode);
                      if (!context.mounted) return;
                      if (result.isSuccess) {
                        showAppMessage(context, t.settings.importDone(count: result.value ?? 0));
                      } else if (result.error?.params['cancelled'] != true) {
                        showAppError(context, result.error!);
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  ThemeMode _themeModeOf(String stored) => switch (stored) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}

/// Display name for a stored locale code.
String _languageLabel(Translations t, String localeCode) => localeCode == 'es' ? t.settings.spanish : t.settings.english;

/// Locale-aware wall-clock label for the reminder time (e.g. "9:00 PM").
String _formatTime(int hour, int minute) {
  final locale = LocaleSettings.currentLocale.languageCode;
  return DateFormat.Hm(locale).format(DateTime(2026, 1, 1, hour, minute));
}

/// Opens the language picker sheet; selection goes through the settings controller.
Future<void> _showLanguageSheet(BuildContext context, String currentCode) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (_) => _LanguageSheet(currentCode: currentCode),
  );
}

/// Language options sheet, mirroring the icon picker sheet on New reward.
class _LanguageSheet extends ConsumerWidget {
  const _LanguageSheet({required this.currentCode});

  final String currentCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final questify = context.questify;
    final controller = ref.read(appSettingsControllerProvider.notifier);

    Widget option(String code, String label) {
      final selected = code == currentCode;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: QuestifyBouncy(
          onPressed: () async {
            await controller.setLocaleCode(code);
            if (context.mounted) Navigator.of(context).pop();
          },
          selected: selected,
          color: selected ? questify.selected : questify.card,
          edgeColor: selected ? QuestifyColors.violet : questify.border,
          borderColor: selected ? QuestifyColors.violet : questify.border,
          borderWidth: selected ? 3 : 2,
          borderRadius: QuestifyRadius.brMd,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              const QuestifyIcon(QuestifyIcons.globe, size: 22, color: QuestifyColors.violetText, strokeWidth: 2.2),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label, style: QuestifyText.label.copyWith(color: questify.text)),
              ),
              if (selected) const QuestifyIcon(QuestifyIcons.check, size: 22, color: QuestifyColors.greenText, strokeWidth: 3),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + MediaQuery.viewPaddingOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(t.settings.language, style: QuestifyText.sheetTitle.copyWith(color: questify.text)),
              ),
              QuestifyCircleButton(icon: QuestifyIcons.close, semanticLabel: t.common.close, onPressed: () => Navigator.of(context).pop()),
            ],
          ),
          const SizedBox(height: 16),
          option('en', t.settings.english),
          option('es', t.settings.spanish),
        ],
      ),
    );
  }
}
