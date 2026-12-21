import 'package:lifevault_app/app/dashboard_shell.dart';
import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/core/widgets/vault_widgets.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _AuthLayout(
      eyebrow: 'A good place to begin',
      title: 'Prepared feels lighter.',
      subtitle:
          'Keep the details your family may need organized, easy to find, '
          'and under your control.',
      child: Column(
        children: [
          const _OnboardingBenefit(
            icon: Icons.folder_outlined,
            title: 'Bring important records together',
            body: 'Keep identity, home, vehicle and policy details organized.',
          ),
          const SizedBox(height: 12),
          const _OnboardingBenefit(
            icon: Icons.notifications_none,
            title: 'Stay ahead of key dates',
            body: 'See renewals and reminders in one simple overview.',
          ),
          const SizedBox(height: 12),
          const _OnboardingBenefit(
            icon: Icons.people_outline,
            title: 'Make family planning easier',
            body: 'Plan what to share and with whom when you are ready.',
          ),
          const SizedBox(height: 22),
          const MockNotice(),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => _push(context, const RegistrationScreen()),
              child: const Text('Continue'),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => _push(context, const LoginScreen()),
            child: Text(
              'Already have an account? Sign in',
              style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.blue),
            ),
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;
    _openPreview(context);
  }

  @override
  Widget build(BuildContext context) {
    return _AuthLayout(
      eyebrow: 'Welcome back',
      title: 'Sign in to your vault',
      subtitle: 'Pick up right where you left off.',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _EmailField(),
            const SizedBox(height: 16),
            TextFormField(
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'Enter a password' : null,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => _showPreviewMessage(context),
                child: const Text('Forgot password?'),
              ),
            ),
            const MockNotice(),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _signIn,
                child: const Text('Continue to my vault'),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () => _push(context, const RegistrationScreen()),
                child: const Text('New to LIFEVault? Create an account'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  void _createAccount() {
    if (!_formKey.currentState!.validate()) return;
    _openPreview(context);
  }

  @override
  Widget build(BuildContext context) {
    return _AuthLayout(
      eyebrow: 'Create your private space',
      title: 'Start your family vault',
      subtitle: 'A few details to get your preview ready.',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Full name',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Enter your name'
                  : null,
            ),
            const SizedBox(height: 14),
            const _EmailField(),
            const SizedBox(height: 14),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Create a password',
                prefixIcon: Icon(Icons.lock_outline),
                helperText: 'Use at least 8 characters for this preview.',
              ),
              validator: (value) => (value == null || value.length < 8)
                  ? 'Use at least 8 characters'
                  : null,
            ),
            const SizedBox(height: 18),
            const MockNotice(),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _createAccount,
                child: const Text('Create account'),
              ),
            ),
            TextButton(
              onPressed: () => _push(context, const LoginScreen()),
              child: const Text('Already have an account? Sign in'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthLayout extends StatelessWidget {
  const _AuthLayout({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.canvas,
      appBar: AppBar(
        backgroundColor: AppTheme.canvas,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const BrandMark(compact: true),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: PanelCard(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow.toUpperCase(),
                      style: const TextStyle(
                        color: AppTheme.teal,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(title,
                        style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text(subtitle,
                        style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 24),
                    child,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField();

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      autofillHints: const [AutofillHints.email],
      decoration: const InputDecoration(
        labelText: 'Email address',
        prefixIcon: Icon(Icons.mail_outline),
      ),
      validator: (value) {
        final email = value?.trim() ?? '';
        if (email.isEmpty) return 'Enter your email address';
        if (!email.contains('@') || !email.contains('.')) {
          return 'Enter a valid email address';
        }
        return null;
      },
    );
  }
}

class _OnboardingBenefit extends StatelessWidget {
  const _OnboardingBenefit({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconSurface(
            icon: icon,
            color: const Color(0xFFEAF0F8),
            size: 44,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(body, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _openPreview(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute<void>(builder: (_) => const DashboardShell()),
    (route) => false,
  );
}

void _push(BuildContext context, Widget page) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => page),
  );
}

void _showPreviewMessage(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
        content: Text('Account recovery is not connected in this preview.')),
  );
}
