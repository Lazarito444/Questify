import 'package:material_ui/material_ui.dart';

import '../theme/questify_colors.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_check_button.dart';
import 'questify_coin.dart';

/// One-time task row: soft blue, square check, flat reward pill.
class QuestifyTaskTile extends StatelessWidget {
  const QuestifyTaskTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.reward,
    required this.done,
    required this.onChanged,
  });

  final String title;

  /// Due date / status, e.g. "Due Fri, Dec 11".
  final String subtitle;
  final int reward;
  final bool done;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF14303F) : QuestifyColors.blueSoft,
        borderRadius: QuestifyRadius.brLg,
      ),
      child: Row(
        children: [
          QuestifyCheckButton.task(checked: done, onChanged: onChanged, semanticLabel: title),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: QuestifyText.cardTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: QuestifyText.caption.copyWith(color: dark ? const Color(0xFF9FB6C8) : QuestifyColors.blueMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          QuestifyCoinChip(amount: reward, style: QuestifyCoinChipStyle.soft, signed: true),
        ],
      ),
    );
  }
}
