import 'package:lifevault_app/app/app_section.dart';
import 'package:lifevault_app/core/data/mock_vault_data.dart';
import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/core/widgets/vault_widgets.dart';
import 'package:material_ui/material_ui.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({required this.onNavigate, super.key});

  final ValueChanged<AppSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        return SingleChildScrollView(
          padding: EdgeInsets.all(wide ? 32 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeading(
                title: 'Good morning, Alex',
                subtitle:
                    'Here’s a clear view of the important things in your vault.',
              ),
              const MockNotice(),
              const SizedBox(height: 22),
              _WelcomeCard(onUpload: () => onNavigate(AppSection.documents)),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 1000 ? 4 : 2;
                  return GridView.count(
                    crossAxisCount: columns,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: columns == 4 ? 1.65 : 1.25,
                    children: [
                      _MetricCard(
                        icon: Icons.folder_open_outlined,
                        title: 'Documents',
                        value: '24',
                        footnote: 'Across 6 categories',
                        tint: const Color(0xFFE9EFF8),
                        onTap: () => onNavigate(AppSection.documents),
                      ),
                      _MetricCard(
                        icon: Icons.shield_outlined,
                        title: 'Policies',
                        value: '3',
                        footnote: '1 renewal coming up',
                        tint: const Color(0xFFE5F3EF),
                        onTap: () => onNavigate(AppSection.insurance),
                      ),
                      _MetricCard(
                        icon: Icons.people_outline,
                        title: 'Family',
                        value: '3',
                        footnote: 'People in your circle',
                        tint: const Color(0xFFF4EAF4),
                        onTap: () => onNavigate(AppSection.family),
                      ),
                      _MetricCard(
                        icon: Icons.notifications_none,
                        title: 'Reminders',
                        value: '2',
                        footnote: 'Due this month',
                        tint: const Color(0xFFFFF1DF),
                        onTap: () => onNavigate(AppSection.reminders),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 28),
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _RecentDocuments(onNavigate: onNavigate)),
                    const SizedBox(width: 18),
                    Expanded(child: _UpcomingReminders(onNavigate: onNavigate)),
                  ],
                )
              else ...[
                _RecentDocuments(onNavigate: onNavigate),
                const SizedBox(height: 18),
                _UpcomingReminders(onNavigate: onNavigate),
              ],
              const SizedBox(height: 24),
              const MockNotice(),
            ],
          ),
        );
      },
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.onUpload});

  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppTheme.navy, Color(0xFF27476E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 20,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your life, thoughtfully organized.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'A little organization today can make tomorrow feel easier.',
                  style: TextStyle(color: Color(0xFFD8E1ED), height: 1.45),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: onUpload,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.navy,
            ),
            icon: const Icon(Icons.add),
            label: const Text('Add a document'),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.footnote,
    required this.tint,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final String footnote;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$title: $value. $footnote',
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: PanelCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconSurface(icon: icon, color: tint, size: 38),
              const Spacer(),
              Row(
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: AppTheme.navy,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                footnote,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppTheme.muted, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecentDocuments extends StatelessWidget {
  const _RecentDocuments({required this.onNavigate});

  final ValueChanged<AppSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Recently organized',
            actionLabel: 'View all',
            onAction: () => onNavigate(AppSection.documents),
          ),
          const SizedBox(height: 10),
          for (final document in MockVaultData.documents.take(3))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                children: [
                  IconSurface(
                    icon: document.icon,
                    color: document.color,
                    size: 42,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          document.name,
                          style: const TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${document.category} · ${document.updated}',
                          style: const TextStyle(
                            color: AppTheme.muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppTheme.muted),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _UpcomingReminders extends StatelessWidget {
  const _UpcomingReminders({required this.onNavigate});

  final ValueChanged<AppSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Coming up',
            actionLabel: 'All reminders',
            onAction: () => onNavigate(AppSection.reminders),
          ),
          const SizedBox(height: 10),
          for (final (title, due, icon) in MockVaultData.upcomingItems)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: IconSurface(
                icon: icon,
                color: const Color(0xFFFFF1DF),
                size: 40,
              ),
              title: Text(title),
              subtitle: Text(due),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => onNavigate(AppSection.reminders),
            ),
        ],
      ),
    );
  }
}
