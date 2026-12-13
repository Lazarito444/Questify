import 'package:material_ui/material_ui.dart';

import '../icons/questify_icons.dart';
import '../theme/questify_colors.dart';
import '../theme/questify_theme.dart';
import '../theme/questify_tokens.dart';
import '../theme/questify_typography.dart';
import 'questify_button.dart';
import 'questify_icon.dart';

/// 4-column grid: 7 preset icons + "More" (opens [showQuestifyIconSheet]). When
/// a library icon is chosen it takes the "More" slot with a search badge.
class QuestifyIconPicker extends StatelessWidget {
  const QuestifyIconPicker({
    super.key,
    required this.selectedId,
    required this.tone,
    required this.onChanged,
    this.sheetTitle,
    this.searchHint,
    this.moreLabel,
    this.iconsCountLabel,
    this.noResultsLabel,
    this.closeLabel,
  });

  final String selectedId;

  /// Colour used for the selected tile.
  final QuestifyTone tone;
  final ValueChanged<String> onChanged;

  /// Localized sheet strings; English defaults match the canvas.
  final String? sheetTitle;
  final String? searchHint;
  final String? moreLabel;
  final String Function(int count)? iconsCountLabel;
  final String Function(String query)? noResultsLabel;
  final String? closeLabel;

  @override
  Widget build(BuildContext context) {
    final presets = QuestifyIconLibrary.presets;
    final isCustom = !presets.any((p) => p.id == selectedId);
    final custom = QuestifyIconLibrary.byId(selectedId);

    Future<void> openSheet() async {
      final id = await showQuestifyIconSheet(
        context,
        selectedId: selectedId,
        tone: tone,
        title: sheetTitle,
        searchHint: searchHint,
        iconsCountLabel: iconsCountLabel,
        noResultsLabel: noResultsLabel,
        closeLabel: closeLabel,
      );
      if (id != null) onChanged(id);
    }

    return GridView(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        mainAxisExtent: 52,
      ),
      shrinkWrap: true,
      clipBehavior: Clip.none,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (final p in presets)
          _IconTile(
            path: p.path,
            label: p.label,
            selected: p.id == selectedId,
            tone: tone,
            onTap: () => onChanged(p.id),
          ),
        if (isCustom)
          _IconTile(
            path: custom.path,
            label: '${custom.label}, change icon',
            selected: true,
            tone: tone,
            onTap: openSheet,
            badge: true,
          )
        else
          _MoreTile(onTap: openSheet, label: moreLabel),
      ],
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({
    required this.path,
    required this.label,
    required this.selected,
    required this.tone,
    required this.onTap,
    this.badge = false,
    this.height = 52,
  });

  final String path;
  final String label;
  final bool selected;
  final QuestifyTone tone;
  final VoidCallback onTap;
  final bool badge;
  final double height;

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final tile = QuestifyBouncy(
      onPressed: onTap,
      semanticLabel: label,
      selected: selected,
      color: selected ? tone.tint : questify.soft,
      edgeColor: selected ? tone.color : questify.soft,
      borderColor: selected ? tone.color : null,
      borderWidth: selected ? 3 : 0,
      depth: selected ? QuestifyDepth.chip : 0,
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      child: SizedBox(
        height: height - (selected ? 6 + QuestifyDepth.chip : 0),
        child: Center(
          child: QuestifyIcon(path, size: selected ? 26 : 24, color: selected ? tone.color : questify.muted, strokeWidth: selected ? 2.3 : 2.2),
        ),
      ),
    );
    if (!badge) return tile;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(child: tile),
        Positioned(
          top: -8,
          right: -8,
          child: ExcludeSemantics(
            child: Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: QuestifyColors.ink,
                shape: BoxShape.circle,
                border: Border.all(color: QuestifyColors.white, width: 2),
              ),
              child: const QuestifyIcon(QuestifyIcons.search, size: 11, color: QuestifyColors.white, strokeWidth: 3.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({required this.onTap, this.label});
  final VoidCallback onTap;
  final String? label;

  @override
  Widget build(BuildContext context) => QuestifyBouncy(
    onPressed: onTap,
    semanticLabel: label ?? 'More icons',
    color: QuestifyColors.violetSelected,
    edgeColor: QuestifyColors.violetSelected,
    borderColor: QuestifyColors.violetDashed,
    borderWidth: 2,
    depth: 0,
    borderRadius: const BorderRadius.all(Radius.circular(16)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const QuestifyIcon(QuestifyIcons.search, size: 20, color: QuestifyColors.violetText, strokeWidth: 2.6),
        Text(
          label ?? 'More',
          style: QuestifyText.micro.copyWith(fontSize: 11, fontWeight: FontWeight.w900, color: QuestifyColors.violetText),
        ),
      ],
    ),
  );
}

/// Searchable icon library sheet. Returns the picked id or null.
Future<String?> showQuestifyIconSheet(
  BuildContext context, {
  required String selectedId,
  required QuestifyTone tone,
  String? title,
  String? searchHint,
  String Function(int count)? iconsCountLabel,
  String Function(String query)? noResultsLabel,
  String? closeLabel,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => FractionallySizedBox(
      heightFactor: 0.78,
      child: _QuestifyIconSheet(
        selectedId: selectedId,
        tone: tone,
        title: title,
        searchHint: searchHint,
        iconsCountLabel: iconsCountLabel,
        noResultsLabel: noResultsLabel,
        closeLabel: closeLabel,
      ),
    ),
  );
}

class _QuestifyIconSheet extends StatefulWidget {
  const _QuestifyIconSheet({required this.selectedId, required this.tone, this.title, this.searchHint, this.iconsCountLabel, this.noResultsLabel, this.closeLabel});
  final String selectedId;
  final QuestifyTone tone;
  final String? title;
  final String? searchHint;
  final String Function(int count)? iconsCountLabel;
  final String Function(String query)? noResultsLabel;
  final String? closeLabel;

  @override
  State<_QuestifyIconSheet> createState() => _QuestifyIconSheetState();
}

class _QuestifyIconSheetState extends State<_QuestifyIconSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final questify = context.questify;
    final results = QuestifyIconLibrary.search(_query);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(widget.title ?? 'Choose an icon', style: QuestifyText.sheetTitle.copyWith(color: questify.text)),
              ),
              QuestifyCircleButton(icon: QuestifyIcons.close, semanticLabel: widget.closeLabel ?? 'Close icon picker', onPressed: () => Navigator.pop(context)),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            autofocus: false,
            onChanged: (v) => setState(() => _query = v),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: widget.searchHint ?? 'Search: cake, travel, sleep…',
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: QuestifyIcon(QuestifyIcons.search, size: 20, color: questify.muted, strokeWidth: 2.6),
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 44),
            ),
          ),
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Text(widget.iconsCountLabel?.call(results.length) ?? '${results.length} ${results.length == 1 ? 'icon' : 'icons'}', style: QuestifyText.micro.copyWith(color: questify.muted)),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: results.isEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: Text(
                      widget.noResultsLabel?.call(_query) ?? 'No icons match “$_query”. Try a broader word like food or fun.',
                      textAlign: TextAlign.center,
                      style: QuestifyText.caption.copyWith(color: questify.muted, fontSize: 14),
                    ),
                  )
                : GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 6,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      mainAxisExtent: 52,
                    ),
                    itemCount: results.length,
                    itemBuilder: (_, i) {
                      final r = results[i];
                      return _IconTile(
                        path: r.path,
                        label: r.label,
                        selected: r.id == widget.selectedId,
                        tone: widget.tone,
                        height: 52,
                        onTap: () => Navigator.pop(context, r.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
