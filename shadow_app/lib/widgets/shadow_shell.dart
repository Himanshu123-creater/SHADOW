import 'package:material_ui/material_ui.dart';
import '../theme/shadow_theme.dart';
import 'cyber_wallpaper.dart';
import 'shadow_widgets.dart';

class NavDestinationItem {
  final String label;
  final String shortLabel;
  final IconData icon;
  final IconData selectedIcon;

  const NavDestinationItem({
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.selectedIcon,
  });
}

const List<NavDestinationItem> shadowDestinations = [
  NavDestinationItem(
    label: 'Dashboard',
    shortLabel: 'Home',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard_rounded,
  ),
  NavDestinationItem(
    label: 'AI Scam Scanner',
    shortLabel: 'Scanner',
    icon: Icons.radar_outlined,
    selectedIcon: Icons.radar_rounded,
  ),
  NavDestinationItem(
    label: 'Link Inspector',
    shortLabel: 'Links',
    icon: Icons.link_outlined,
    selectedIcon: Icons.link_rounded,
  ),
  NavDestinationItem(
    label: 'Community Intel',
    shortLabel: 'Community',
    icon: Icons.groups_outlined,
    selectedIcon: Icons.groups_rounded,
  ),
  NavDestinationItem(
    label: 'Scam Assistant',
    shortLabel: 'Assist',
    icon: Icons.support_agent_outlined,
    selectedIcon: Icons.support_agent_rounded,
  ),
  NavDestinationItem(
    label: 'Scan History',
    shortLabel: 'History',
    icon: Icons.history_outlined,
    selectedIcon: Icons.history_rounded,
  ),
  NavDestinationItem(
    label: 'Testing Lab',
    shortLabel: 'Lab',
    icon: Icons.science_outlined,
    selectedIcon: Icons.science_rounded,
  ),
];

class ShadowShell extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;
  final Widget body;
  final bool isAuthenticated;
  final VoidCallback? onAuthPressed;

  const ShadowShell({
    super.key,
    required this.selectedIndex,
    required this.onSelectIndex,
    required this.body,
    this.isAuthenticated = false,
    this.onAuthPressed,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final isTablet = width >= 640 && width < 960;

    return Scaffold(
      backgroundColor: ShadowTheme.bgBase,
      appBar: isDesktop
          ? null
          : AppBar(
              backgroundColor: ShadowTheme.bgDeep,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              titleSpacing: 16,
              title: const ShadowBrandMark(compact: true),
              actions: [
                if (onAuthPressed != null)
                  IconButton(
                    tooltip: isAuthenticated ? 'Sign Out' : 'Sign In',
                    onPressed: onAuthPressed,
                    icon: Icon(
                      isAuthenticated
                          ? Icons.logout_rounded
                          : Icons.login_rounded,
                      color: ShadowTheme.accentBright,
                    ),
                  ),
                const Padding(
                  padding: EdgeInsets.only(right: 14),
                  child: DemoModeBadge(customText: 'AI LIVE'),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1),
                child: Container(height: 1, color: ShadowTheme.borderSubtle),
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            _DesktopSidebar(
              selectedIndex: selectedIndex,
              onSelectIndex: onSelectIndex,
              isAuthenticated: isAuthenticated,
              onAuthPressed: onAuthPressed,
            )
          else if (isTablet)
            _TabletRail(
              selectedIndex: selectedIndex,
              onSelectIndex: onSelectIndex,
            ),
          Expanded(
            child: Stack(
              children: [
                // Live futuristic cybersecurity wallpaper (persists across screen switches)
                const Positioned.fill(
                  child: IgnorePointer(
                    child: CyberWallpaper(),
                  ),
                ),
                SafeArea(
                  top: isDesktop,
                  bottom: false,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: KeyedSubtree(
                      key: ValueKey(selectedIndex),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1140),
                          child: body,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: (isDesktop || isTablet)
          ? null
          : _MobileBottomNav(
              selectedIndex: selectedIndex,
              onSelectIndex: onSelectIndex,
            ),
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;
  final bool isAuthenticated;
  final VoidCallback? onAuthPressed;

  const _DesktopSidebar({
    required this.selectedIndex,
    required this.onSelectIndex,
    required this.isAuthenticated,
    required this.onAuthPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 268,
      decoration: const BoxDecoration(
        color: ShadowTheme.bgDeep,
        border: Border(
          right: BorderSide(color: ShadowTheme.borderSubtle),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 14),
            child: ShadowBrandMark(),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: DemoModeBadge(customText: 'SERVERPOD + GEMINI AI'),
          ),
          const SizedBox(height: 18),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 22),
            child: Text(
              'SECURITY MODULES',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.6,
                color: ShadowTheme.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: shadowDestinations.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final item = shadowDestinations[index];
                final selected = index == selectedIndex;
                return Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: () => onSelectIndex(index),
                    borderRadius: BorderRadius.circular(12),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: selected
                            ? LinearGradient(
                                colors: [
                                  ShadowTheme.accentPrimary
                                      .withValues(alpha: 0.18),
                                  ShadowTheme.accentElectric
                                      .withValues(alpha: 0.08),
                                ],
                              )
                            : null,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? ShadowTheme.accentPrimary.withValues(alpha: 0.48)
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            selected ? item.selectedIcon : item.icon,
                            size: 20,
                            color: selected
                                ? ShadowTheme.accentBright
                                : ShadowTheme.textSecondary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item.label,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected
                                    ? ShadowTheme.textPrimary
                                    : ShadowTheme.textSecondary,
                              ),
                            ),
                          ),
                          if (selected)
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: ShadowTheme.accentBright,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (onAuthPressed != null) ...[
                  OutlinedButton.icon(
                    onPressed: onAuthPressed,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ShadowTheme.accentBright,
                      side: const BorderSide(color: ShadowTheme.borderAccent),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: Icon(
                      isAuthenticated
                          ? Icons.logout_rounded
                          : Icons.login_rounded,
                      size: 18,
                    ),
                    label: Text(isAuthenticated ? 'Sign Out' : 'Sign In'),
                  ),
                  const SizedBox(height: 10),
                ],
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ShadowTheme.bgSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ShadowTheme.borderSubtle),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'System Architecture',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: ShadowTheme.textPrimary,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Scam Scanner, Link Inspector & Scan History use Serverpod + PostgreSQL + Gemini AI.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: ShadowTheme.textMuted,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletRail extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;

  const _TabletRail({
    required this.selectedIndex,
    required this.onSelectIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ShadowTheme.bgDeep,
        border: Border(right: BorderSide(color: ShadowTheme.borderSubtle)),
      ),
      child: NavigationRail(
        backgroundColor: Colors.transparent,
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelectIndex,
        labelType: NavigationRailLabelType.all,
        indicatorColor: ShadowTheme.accentPrimary.withValues(alpha: 0.16),
        selectedIconTheme: const IconThemeData(color: ShadowTheme.accentBright),
        unselectedIconTheme:
            const IconThemeData(color: ShadowTheme.textSecondary),
        selectedLabelTextStyle: const TextStyle(
          color: ShadowTheme.accentBright,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelTextStyle: const TextStyle(
          color: ShadowTheme.textMuted,
          fontSize: 11,
        ),
        destinations: shadowDestinations
            .map(
              (d) => NavigationRailDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: Text(d.shortLabel),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MobileBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;

  const _MobileBottomNav({
    required this.selectedIndex,
    required this.onSelectIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ShadowTheme.bgDeep,
        border: Border(top: BorderSide(color: ShadowTheme.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(shadowDestinations.length, (index) {
              final item = shadowDestinations[index];
              final selected = index == selectedIndex;
              return Expanded(
                child: InkWell(
                  onTap: () => onSelectIndex(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        selected ? item.selectedIcon : item.icon,
                        size: 21,
                        color: selected
                            ? ShadowTheme.accentBright
                            : ShadowTheme.textMuted,
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          item.shortLabel,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                            color: selected
                                ? ShadowTheme.accentBright
                                : ShadowTheme.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
