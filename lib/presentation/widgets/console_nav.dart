import 'package:material_ui/material_ui.dart';
import 'package:questify/presentation/theme/app_tokens.dart';

/// One destination on the physical-looking console nav.
class ConsoleNavItem {
  /// Icon shown when the destination is inactive.
  final IconData icon;

  /// Icon shown when the destination is active.
  final IconData activeIcon;

  /// Uppercase utility label.
  final String label;

  /// Creates a nav destination.
  const ConsoleNavItem({required this.icon, required this.activeIcon, required this.label});
}

/// Bottom navigation styled as metal keys with brass selection marks.
class ConsoleNav extends StatelessWidget {
  /// Index of the active destination.
  final int index;

  /// Destinations in display order.
  final List<ConsoleNavItem> items;

  /// Called with the tapped destination index.
  final ValueChanged<int> onSelected;

  /// Creates the console nav.
  const ConsoleNav({
    super.key,
    required this.index,
    required this.items,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTokens.consoleRaised,
        border: Border(top: BorderSide(color: AppTokens.brass, width: 2)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _Key(
                    item: items[i],
                    active: i == index,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Key extends StatelessWidget {
  final ConsoleNavItem item;
  final bool active;
  final VoidCallback onTap;

  const _Key({required this.item, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? AppTokens.brass : AppTokens.paper.withValues(alpha: 0.58);
    return Semantics(
      button: true,
      selected: active,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: active ? 28 : 0,
              height: 3,
              color: AppTokens.brass,
            ),
            const SizedBox(height: 10),
            Icon(active ? item.activeIcon : item.icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              item.label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 9,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
