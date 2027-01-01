import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/widgets.dart';
import 'package:macos_ui/macos_ui.dart';

import '../theme/osmium_mac_theme.dart';
import '../theme/osmium_typography.dart';

class ServerInfoBar extends StatelessWidget {
  const ServerInfoBar({
    super.key,
    required this.title,
    required this.message,
    this.actions = const [],
    this.onClose,
  });

  final String title;
  final String message;
  final List<Widget> actions;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final dark = OsmiumMacTheme.isDark(context);
    final typography = MacosTheme.of(context).typography;
    final font = OsmiumTypography.fallback.first;
    final tone = dark ? const Color(0xFFF0B458) : const Color(0xFF9E5400);
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: tone.withValues(alpha: dark ? .12 : .07),
          border: Border.all(color: tone.withValues(alpha: .23)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: MacosIcon(CupertinoIcons.exclamationmark_triangle_fill, size: 17, color: tone),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OsmiumText(title, style: typography.headline.copyWith(fontFamily: font)),
                  const SizedBox(height: 4),
                  OsmiumText(message, style: typography.body.copyWith(fontFamily: font)),
                  if (actions.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(spacing: 8, runSpacing: 8, children: actions),
                  ],
                ],
              ),
            ),
            if (onClose != null)
              MacosIconButton(
                icon: MacosIcon(
                  CupertinoIcons.xmark,
                  size: 13,
                  color: OsmiumMacTheme.secondaryText(context),
                ),
                backgroundColor: const Color(0x00000000),
                onPressed: onClose,
              ),
          ],
        ),
      ),
    );
  }
}
