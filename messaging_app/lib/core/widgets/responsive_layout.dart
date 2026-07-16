import 'package:flutter/material.dart';
import '../config/app_config.dart';

enum ScreenSize { mobile, tablet, desktop }

/// Reports which [ScreenSize] bucket the current width falls into,
/// using the breakpoints defined in [AppConfig].
class Breakpoints {
  Breakpoints._();

  static ScreenSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConfig.tabletBreakpoint) return ScreenSize.desktop;
    if (width >= AppConfig.mobileBreakpoint) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }

  static bool isDesktop(BuildContext context) => of(context) == ScreenSize.desktop;
  static bool isTablet(BuildContext context) => of(context) == ScreenSize.tablet;
  static bool isMobile(BuildContext context) => of(context) == ScreenSize.mobile;
}

/// Picks the right builder for the current breakpoint. Falls back
/// gracefully: tablet -> desktop -> mobile, desktop -> tablet -> mobile.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final WidgetBuilder mobile;
  final WidgetBuilder? tablet;
  final WidgetBuilder? desktop;

  @override
  Widget build(BuildContext context) {
    final size = Breakpoints.of(context);
    switch (size) {
      case ScreenSize.desktop:
        return (desktop ?? tablet ?? mobile)(context);
      case ScreenSize.tablet:
        return (tablet ?? desktop ?? mobile)(context);
      case ScreenSize.mobile:
        return mobile(context);
    }
  }
}

/// The Telegram/Discord-style three-pane desktop/tablet shell:
/// [sidebar] (chat list + nav) | [content] (conversation) | [detail]
/// (optional profile/info panel). On mobile only one pane shows at a
/// time and navigation is handled by the router instead.
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({
    super.key,
    required this.sidebar,
    required this.content,
    this.detail,
    this.sidebarWidth = 320,
    this.detailWidth = 320,
  });

  final Widget sidebar;
  final Widget content;
  final Widget? detail;
  final double sidebarWidth;
  final double detailWidth;

  @override
  Widget build(BuildContext context) {
    final size = Breakpoints.of(context);
    final border = Theme.of(context).colorScheme.outline;

    if (size == ScreenSize.mobile) {
      // Mobile: router decides which single pane is visible.
      return content;
    }

    return Row(
      children: [
        SizedBox(
          width: sidebarWidth,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(right: BorderSide(color: border)),
            ),
            child: sidebar,
          ),
        ),
        Expanded(child: content),
        if (detail != null && size == ScreenSize.desktop)
          SizedBox(
            width: detailWidth,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(left: BorderSide(color: border)),
              ),
              child: detail,
            ),
          ),
      ],
    );
  }
}
