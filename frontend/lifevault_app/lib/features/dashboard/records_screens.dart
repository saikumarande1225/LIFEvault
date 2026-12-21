import 'package:lifevault_app/core/data/mock_vault_data.dart';
import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/core/widgets/vault_widgets.dart';
import 'package:material_ui/material_ui.dart';

class InsuranceScreen extends StatelessWidget {
  const InsuranceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Insurance',
            subtitle: 'Keep policy details and renewal dates in one place.',
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          const _SummaryStrip(
            icon: Icons.shield_outlined,
            title: '3 policies in your overview',
            detail: 'One policy may need your attention soon.',
            tint: Color(0xFFE5F3EF),
          ),
          const SizedBox(height: 16),
          for (final (name, provider, renewal, status, icon)
              in MockVaultData.policies)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: PanelCard(
                child: Row(
                  children: [
                    IconSurface(
                      icon: icon,
                      color: const Color(0xFFE8EFF9),
                      size: 48,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              color: AppTheme.navy,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$provider · $renewal',
                            style: const TextStyle(
                              color: AppTheme.muted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    StatusBadge(
                      label: status,
                      color: status == 'Active'
                          ? AppTheme.teal
                          : const Color(0xFFAA762A),
                    ),
                  ],
                ),
              ),
            ),
          const MockNotice(),
        ],
      ),
    );
  }
}

class VehiclesScreen extends StatelessWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Vehicles',
            subtitle: 'Keep ownership, cover and maintenance records together.',
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          for (final (name, details, status, icon) in MockVaultData.vehicles)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: PanelCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconSurface(
                          icon: icon,
                          color: const Color(0xFFE9EFF8),
                          size: 50,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                  color: AppTheme.navy,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(details),
                            ],
                          ),
                        ),
                        const Icon(Icons.more_horiz, color: AppTheme.muted),
                      ],
                    ),
                    const Divider(height: 26),
                    Row(
                      children: [
                        const Icon(
                          Icons.event_available_outlined,
                          size: 18,
                          color: AppTheme.teal,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(status)),
                        const Text(
                          'View records',
                          style: TextStyle(
                            color: AppTheme.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          const MockNotice(),
        ],
      ),
    );
  }
}

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeading(
            title: 'Family',
            subtitle:
                'See who is part of your circle and plan sharing carefully.',
            trailing: FilledButton.icon(
              onPressed: () => _showInviteDialog(context),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Invite'),
            ),
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          const _SummaryStrip(
            icon: Icons.people_outline,
            title: 'Your family circle',
            detail: '3 sample profiles · no invitations are sent',
            tint: Color(0xFFF4EAF4),
          ),
          const SizedBox(height: 16),
          for (final (name, role, initials, color)
              in MockVaultData.familyMembers)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: PanelCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: color,
                      child: Text(
                        initials,
                        style: const TextStyle(
                          color: AppTheme.navy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              color: AppTheme.navy,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(role),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppTheme.muted),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 4),
          const PanelCard(
            child: Row(
              children: [
                Icon(Icons.info_outline, color: AppTheme.blue),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Family sharing and invitations are visual previews only.',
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

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final _enabled = <bool>[true, true, false];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Reminders',
            subtitle: 'A gentle heads-up for the dates you choose to track.',
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          for (var index = 0;
              index < MockVaultData.upcomingItems.length;
              index++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: PanelCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _enabled[index],
                  onChanged: (value) => setState(() => _enabled[index] = value),
                  title: Text(
                    MockVaultData.upcomingItems[index].$1,
                    style: const TextStyle(
                      color: AppTheme.navy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(MockVaultData.upcomingItems[index].$2),
                  secondary: IconSurface(
                    icon: MockVaultData.upcomingItems[index].$3,
                    color: const Color(0xFFFFF1DF),
                    size: 42,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          const Text(
            'Switches only change this preview; no notifications are scheduled.',
            style: TextStyle(color: AppTheme.muted, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Emergency',
            subtitle:
                'Plan ahead for the information you may want close at hand.',
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFFCEEEE),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFF0D7D7)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.health_and_safety_outlined,
                    color: Color(0xFFA44747)),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'This is a planning preview only. It does not contact '
                    'emergency services or share information.',
                    style: TextStyle(color: Color(0xFF7C3939), height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const PanelCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trusted contacts',
                  style: TextStyle(
                    color: AppTheme.navy,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 14),
                _ContactRow(
                  initials: 'JM',
                  name: 'Jamie Morgan',
                  relation: 'Partner · sample contact',
                ),
                Divider(height: 26),
                _ContactRow(
                  initials: 'TR',
                  name: 'Taylor Reed',
                  relation: 'Friend · sample contact',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const PanelCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Information to review',
                  style: TextStyle(
                    color: AppTheme.navy,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 12),
                _CheckLine(label: 'Emergency contacts'),
                _CheckLine(label: 'Important medical notes'),
                _CheckLine(label: 'Selected insurance details'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content:
                      Text('Emergency access is not active in this preview.'),
                ),
              ),
              icon: const Icon(Icons.visibility_outlined),
              label: const Text('Preview sharing options'),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({required this.onSecurity, super.key});

  final VoidCallback onSecurity;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Profile',
            subtitle: 'Manage your personal details and preferences.',
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          const PanelCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xFFE5EDF8),
                  child: Text(
                    'AM',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alex Morgan',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text('alex.morgan@example.test'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          PanelCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('Personal details'),
                  subtitle: const Text('Name and contact preferences'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showMockMessage(context),
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Security settings'),
                  subtitle: const Text('Review account protection options'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: onSecurity,
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.notifications_none),
                  title: const Text('Notifications'),
                  subtitle:
                      const Text('Choose what you would like to hear about'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showMockMessage(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _showMockMessage(context),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}

class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  State<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends State<SecuritySettingsScreen> {
  bool _biometrics = true;
  bool _newDeviceAlerts = true;
  bool _sessionAlerts = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Security settings',
            subtitle: 'Review the protections planned for your account.',
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          const _SummaryStrip(
            icon: Icons.shield_outlined,
            title: 'Security preview',
            detail: 'No real account or security controls are connected.',
            tint: Color(0xFFE5F3EF),
          ),
          const SizedBox(height: 16),
          PanelCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  value: _biometrics,
                  onChanged: (value) => setState(() => _biometrics = value),
                  secondary: const Icon(Icons.fingerprint),
                  title: const Text('Biometric unlock'),
                  subtitle: const Text('Use device biometrics when available'),
                ),
                const Divider(height: 1, indent: 64),
                SwitchListTile(
                  value: _newDeviceAlerts,
                  onChanged: (value) =>
                      setState(() => _newDeviceAlerts = value),
                  secondary: const Icon(Icons.devices_outlined),
                  title: const Text('New device alerts'),
                  subtitle: const Text('Review sign-ins from new devices'),
                ),
                const Divider(height: 1, indent: 64),
                SwitchListTile(
                  value: _sessionAlerts,
                  onChanged: (value) => setState(() => _sessionAlerts = value),
                  secondary: const Icon(Icons.notifications_none),
                  title: const Text('Session reminders'),
                  subtitle: const Text('See a reminder when a session starts'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const PanelCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.key_outlined, color: AppTheme.blue),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Multi-factor authentication, passkeys, active sessions, '
                    'and recovery options will be designed with the identity '
                    'provider. These sample switches do not change real security.',
                    style: TextStyle(height: 1.5),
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

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({
    required this.icon,
    required this.title,
    required this.detail,
    required this.tint,
  });

  final IconData icon;
  final String title;
  final String detail;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      child: Row(
        children: [
          IconSurface(icon: icon, color: tint, size: 46),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(detail),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.initials,
    required this.name,
    required this.relation,
  });

  final String initials;
  final String name;
  final String relation;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFE8EFF9),
          child: Text(
            initials,
            style: const TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppTheme.navy,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(relation),
            ],
          ),
        ),
        const StatusBadge(label: 'Sample'),
      ],
    );
  }
}

class _CheckLine extends StatelessWidget {
  const _CheckLine({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline,
              color: AppTheme.teal, size: 19),
          const SizedBox(width: 9),
          Text(label),
        ],
      ),
    );
  }
}

void _showInviteDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Invite a family member'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: 'Email address',
              hintText: 'name@example.com',
            ),
          ),
          SizedBox(height: 12),
          MockNotice(),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Preview only: no invitation was sent.'),
              ),
            );
          },
          child: const Text('Preview invite'),
        ),
      ],
    ),
  );
}

void _showMockMessage(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
        content: Text('This setting is not connected in the preview.')),
  );
}
