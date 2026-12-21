enum AppSection {
  home,
  documents,
  insurance,
  vehicles,
  family,
  reminders,
  emergency,
  profile,
  security,
}

extension AppSectionLabel on AppSection {
  String get label => switch (this) {
        AppSection.home => 'Home',
        AppSection.documents => 'My Documents',
        AppSection.insurance => 'Insurance',
        AppSection.vehicles => 'Vehicles',
        AppSection.family => 'Family',
        AppSection.reminders => 'Reminders',
        AppSection.emergency => 'Emergency',
        AppSection.profile => 'Profile',
        AppSection.security => 'Security',
      };
}
