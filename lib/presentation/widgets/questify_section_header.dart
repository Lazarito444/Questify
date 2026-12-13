import 'package:material_ui/material_ui.dart';

import '../theme/questify_theme.dart';
import '../theme/questify_typography.dart';

/// "Habits ······ Streaks pay up to ×1.5"
class QuestifySectionHeader extends StatelessWidget {
  const QuestifySectionHeader(this.title, {super.key, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: QuestifyText.section.copyWith(color: questify.text)),
          ),
        ),
        if (trailing != null) Text(trailing!, style: QuestifyText.captionStrong.copyWith(color: questify.muted)),
      ],
    );
  }
}
