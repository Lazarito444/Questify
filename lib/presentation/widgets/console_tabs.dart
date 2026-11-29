import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// Text-only tab strip stamped into the paper, replacing pill filters.
class ConsoleTabs<T> extends StatelessWidget {
  /// Tab values and their labels, in display order.
  final List<(T value, String label)> tabs;

  /// Currently selected value.
  final T current;

  /// Called with the selected tab value.
  final ValueChanged<T> onChanged;

  /// Creates a console tab strip.
  const ConsoleTabs({
    super.key,
    required this.tabs,
    required this.current,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
      child: Row(
        children: [
          for (final tab in tabs)
            Semantics(
              button: true,
              selected: tab.$1 == current,
              label: tab.$2,
              child: InkWell(
                onTap: () => onChanged(tab.$1),
                child: Padding(
                  padding: const EdgeInsets.only(right: AppTokens.space5),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tab.$2.toUpperCase(),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: tab.$1 == current ? AppTokens.cobalt : AppTokens.inkSoft,
                        ),
                      ),
                      const SizedBox(height: AppTokens.space2),
                      Container(
                        width: 26,
                        height: 3,
                        color: tab.$1 == current ? AppTokens.brass : AppTokens.line,
                      ),
                      const SizedBox(height: AppTokens.space2),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
