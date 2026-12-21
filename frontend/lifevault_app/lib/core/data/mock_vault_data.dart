import 'package:material_ui/material_ui.dart';

class MockDocument {
  const MockDocument({
    required this.name,
    required this.category,
    required this.updated,
    required this.icon,
    required this.color,
  });

  final String name;
  final String category;
  final String updated;
  final IconData icon;
  final Color color;
}

class MockVaultData {
  static const documents = [
    MockDocument(
      name: 'Passport',
      category: 'Identity',
      updated: 'Updated 2 days ago',
      icon: Icons.badge_outlined,
      color: Color(0xFFE8EFF9),
    ),
    MockDocument(
      name: 'Home insurance policy',
      category: 'Insurance',
      updated: 'Updated 1 week ago',
      icon: Icons.shield_outlined,
      color: Color(0xFFE5F3EF),
    ),
    MockDocument(
      name: 'Vehicle registration',
      category: 'Vehicle',
      updated: 'Updated 2 weeks ago',
      icon: Icons.directions_car_outlined,
      color: Color(0xFFFFF1DF),
    ),
    MockDocument(
      name: 'Medical information',
      category: 'Health',
      updated: 'Updated 1 month ago',
      icon: Icons.favorite_border,
      color: Color(0xFFF9E9EA),
    ),
  ];

  static const upcomingItems = [
    ('Home insurance renewal', 'Due in 12 days', Icons.shield_outlined),
    ('Vehicle inspection', 'Due in 28 days', Icons.directions_car_outlined),
    ('Passport review', 'Due in 3 months', Icons.badge_outlined),
  ];

  static const familyMembers = [
    ('Alex Morgan', 'You · Owner', 'AM', Color(0xFFE5EDF8)),
    ('Jamie Morgan', 'Partner', 'JM', Color(0xFFF6E9E8)),
    ('Taylor Morgan', 'Family member', 'TM', Color(0xFFE7F1EB)),
  ];

  static const vehicles = [
    (
      'Volvo XC60',
      '2022 · AB12 CDE',
      'Insurance renewal in 12 days',
      Icons.directions_car_outlined,
    ),
    (
      'City bicycle',
      '2024 · Personal property',
      'All records up to date',
      Icons.pedal_bike_outlined,
    ),
  ];

  static const policies = [
    (
      'Home & contents',
      'Northstar Mutual',
      'Renews 14 May 2026',
      'Active',
      Icons.home_outlined,
    ),
    (
      'Vehicle cover',
      'Harbor Insurance',
      'Renews 26 May 2026',
      'Renew soon',
      Icons.directions_car_outlined,
    ),
    (
      'Travel protection',
      'Evergreen Cover',
      'Renews 08 Nov 2026',
      'Active',
      Icons.flight_outlined,
    ),
  ];
}
