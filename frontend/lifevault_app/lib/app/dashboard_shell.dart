import 'package:lifevault_app/app/app_section.dart';
import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/core/widgets/vault_widgets.dart';
import 'package:lifevault_app/features/dashboard/dashboard_screens.dart';
import 'package:lifevault_app/features/dashboard/records_screens.dart';
import 'package:lifevault_app/features/documents/document_screens.dart';
import 'package:material_ui/material_ui.dart';

class DashboardShell extends StatefulWidget {
  const DashboardShell({super.key, this.initialSection = AppSection.home});

  final AppSection initialSection;

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  late AppSection _section = widget.initialSection;

  static const _mainSections = [
    AppSection.home,
    AppSection.documents,
    AppSection.insurance,
    AppSection.vehicles,
    AppSection.family,
    AppSection.reminders,
    AppSection.emergency,
  ];

  void _select(AppSection section) {
    setState(() => _section = section);
  }

  void _showMore() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('More', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              for (final section in [
                AppSection.insurance,
                AppSection.vehicles,
                AppSection.reminders,
                AppSection.emergency,
                AppSection.profile,
                AppSection.security,
              ])
                ListTile(
                  leading: Icon(_iconFor(section)),
                  title: Text(section.label),
                  onTap: () {
                    Navigator.pop(context);
                    _select(section);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _screen() => switch (_section) {
        AppSection.home => HomeDashboardScreen(
            onNavigate: _select,
          ),
        AppSection.documents => DocumentsScreen(
            onUpload: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => UploadDocumentScreen(
                  onDone: () {
                    Navigator.of(context).pop();
                    _select(AppSection.documents);
                  },
                ),
              ),
            ),
          ),
        AppSection.insurance => const InsuranceScreen(),
        AppSection.vehicles => const VehiclesScreen(),
        AppSection.family => const FamilyScreen(),
        AppSection.reminders => const RemindersScreen(),
        AppSection.emergency => const EmergencyScreen(),
        AppSection.profile => ProfileScreen(
            onSecurity: () => _select(AppSection.security),
          ),
        AppSection.security => const SecuritySettingsScreen(),
      };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 720;
        final extendedRail = constraints.maxWidth >= 1120;
        return Scaffold(
          appBar: AppBar(
            title: compact
                ? const BrandMark(compact: true)
                : Text(
                    _section.label,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
            actions: [
              IconButton(
                tooltip: 'Open profile',
                onPressed: () => _select(AppSection.profile),
                icon: const CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFFE5EDF8),
                  child: Text(
                    'AM',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
          body: Row(
            children: [
              if (!compact) _buildRail(extendedRail),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1440),
                    child: _screen(),
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: compact ? _buildBottomNavigation() : null,
        );
      },
    );
  }

  Widget _buildRail(bool extended) {
    final selectedIndex = _mainSections.contains(_section)
        ? _mainSections.indexOf(_section)
        : _mainSections.indexOf(AppSection.home);
    return SizedBox(
      width: extended ? 250 : 82,
      child: Material(
        color: Colors.white,
        child: Column(
          children: [
            if (extended)
              const Padding(
                padding: EdgeInsets.fromLTRB(12, 16, 12, 22),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: BrandMark(compact: true),
                ),
              )
            else
              const SizedBox(height: 18),
            Expanded(
              child: NavigationRail(
                extended: extended,
                labelType: extended ? null : NavigationRailLabelType.all,
                selectedIndex: selectedIndex,
                onDestinationSelected: (index) => _select(_mainSections[index]),
                destinations: [
                  for (final section in _mainSections)
                    NavigationRailDestination(
                      icon: Icon(_iconFor(section)),
                      selectedIcon: Icon(_iconFor(section)),
                      label: Text(section.label),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _RailAction(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    extended: extended,
                    onTap: () => _select(AppSection.profile),
                  ),
                  _RailAction(
                    icon: Icons.settings_outlined,
                    label: 'Security',
                    extended: extended,
                    onTap: () => _select(AppSection.security),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final main = [
      AppSection.home,
      AppSection.documents,
      AppSection.family,
    ];
    final isMore = !main.contains(_section);
    final selectedIndex = isMore ? 3 : main.indexOf(_section);
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) {
        if (index == 3) {
          _showMore();
        } else {
          _select(main[index]);
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined),
          selectedIcon: Icon(Icons.grid_view_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.folder_open_outlined),
          selectedIcon: Icon(Icons.folder_rounded),
          label: 'Documents',
        ),
        NavigationDestination(
          icon: Icon(Icons.people_outline),
          selectedIcon: Icon(Icons.people_rounded),
          label: 'Family',
        ),
        NavigationDestination(
          icon: Icon(Icons.more_horiz),
          label: 'More',
        ),
      ],
    );
  }
}

class _RailAction extends StatelessWidget {
  const _RailAction({
    required this.icon,
    required this.label,
    required this.extended,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool extended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return extended
        ? ListTile(
            leading: Icon(icon),
            title: Text(label),
            onTap: onTap,
          )
        : IconButton(
            tooltip: label,
            onPressed: onTap,
            icon: Icon(icon),
          );
  }
}

IconData _iconFor(AppSection section) => switch (section) {
      AppSection.home => Icons.grid_view_outlined,
      AppSection.documents => Icons.folder_open_outlined,
      AppSection.insurance => Icons.shield_outlined,
      AppSection.vehicles => Icons.directions_car_outlined,
      AppSection.family => Icons.people_outline,
      AppSection.reminders => Icons.notifications_none,
      AppSection.emergency => Icons.emergency_outlined,
      AppSection.profile => Icons.person_outline,
      AppSection.security => Icons.lock_outline,
    };
