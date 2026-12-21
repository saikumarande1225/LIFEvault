import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/core/widgets/vault_widgets.dart';
import 'package:lifevault_app/features/auth/auth_screens.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 900;
            final intro = _WelcomeIntro(
              onGetStarted: () => _push(context, const OnboardingScreen()),
              onSignIn: () => _push(context, const LoginScreen()),
            );
            if (!wide) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BrandMark(),
                    const SizedBox(height: 52),
                    intro,
                    const SizedBox(height: 36),
                    const _VaultPreview(),
                  ],
                ),
              );
            }
            return Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 64,
                      vertical: 40,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const BrandMark(),
                        const SizedBox(height: 100),
                        intro,
                        const SizedBox(height: 70),
                        const Text(
                          'Private by design. Ready when you need it.',
                          style: TextStyle(
                            color: AppTheme.muted,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: double.infinity,
                    color: const Color(0xFFF2F5F9),
                    padding: const EdgeInsets.all(56),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: const _VaultPreview(),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _WelcomeIntro extends StatelessWidget {
  const _WelcomeIntro({
    required this.onGetStarted,
    required this.onSignIn,
  });

  final VoidCallback onGetStarted;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF2F1),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'A calmer way to stay prepared',
            style: TextStyle(
              color: AppTheme.teal,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Everything important,\nin one safe place.',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontSize: 46,
                height: 1.12,
              ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Bring your family documents, policies and reminders together in a '
          'private space designed for life’s important moments.',
          style: TextStyle(
            color: AppTheme.muted,
            fontSize: 17,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onGetStarted,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Create your vault'),
            ),
            OutlinedButton(
              onPressed: onSignIn,
              child: const Text('Sign in'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Row(
          children: [
            Icon(Icons.verified_user_outlined, size: 18, color: AppTheme.teal),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Your information stays yours. This preview uses sample data.',
                style: TextStyle(color: AppTheme.muted, fontSize: 13),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _VaultPreview extends StatelessWidget {
  const _VaultPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C142C4C),
            blurRadius: 40,
            offset: Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Your family vault',
                  style: TextStyle(
                    color: AppTheme.navy,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F2EF),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.lock_outline,
                  color: AppTheme.teal,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            'A clear view of what matters',
            style: TextStyle(color: AppTheme.muted, fontSize: 13),
          ),
          const SizedBox(height: 22),
          const Row(
            children: [
              Expanded(
                child: _PreviewStat(
                  number: '24',
                  label: 'Documents',
                  icon: Icons.folder_open_outlined,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _PreviewStat(
                  number: '3',
                  label: 'Family',
                  icon: Icons.people_outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Recently organized',
            style: TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          const _PreviewDocument(
            name: 'Passport',
            subtitle: 'Identity · Updated recently',
            icon: Icons.badge_outlined,
            tint: Color(0xFFE8EFF9),
          ),
          const SizedBox(height: 10),
          const _PreviewDocument(
            name: 'Home insurance',
            subtitle: 'Insurance · Renewal tracked',
            icon: Icons.shield_outlined,
            tint: Color(0xFFE5F3EF),
          ),
          const SizedBox(height: 17),
          const MockNotice(),
        ],
      ),
    );
  }
}

class _PreviewStat extends StatelessWidget {
  const _PreviewStat({
    required this.number,
    required this.label,
    required this.icon,
  });

  final String number;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: AppTheme.blue),
          const SizedBox(height: 10),
          Text(
            number,
            style: const TextStyle(
              color: AppTheme.navy,
              fontSize: 23,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(label,
              style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
        ],
      ),
    );
  }
}

class _PreviewDocument extends StatelessWidget {
  const _PreviewDocument({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.tint,
  });

  final String name;
  final String subtitle;
  final IconData icon;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconSurface(icon: icon, color: tint, size: 42),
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
              Text(
                subtitle,
                style: const TextStyle(color: AppTheme.muted, fontSize: 12),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, color: AppTheme.muted),
      ],
    );
  }
}

void _push(BuildContext context, Widget page) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => page),
  );
}
