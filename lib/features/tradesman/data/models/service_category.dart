class ServiceCategory {
  final String id;
  final String name;
  final String icon;

  const ServiceCategory({
    required this.id,
    required this.name,
    required this.icon,
  });

  static const List<ServiceCategory> all = [
    ServiceCategory(id: 'all', name: 'All', icon: '🔧'),
    ServiceCategory(id: 'electrician', name: 'Electrician', icon: '⚡'),
    ServiceCategory(id: 'plumber', name: 'Plumber', icon: '🚰'),
    ServiceCategory(id: 'carpenter', name: 'Carpenter', icon: '🪚'),
    ServiceCategory(id: 'painter', name: 'Painter', icon: '🎨'),
    ServiceCategory(id: 'locksmith', name: 'Locksmith', icon: '🔒'),
    ServiceCategory(id: 'hvac', name: 'HVAC', icon: '❄️'),
    ServiceCategory(id: 'builder', name: 'Builder', icon: '🏗️'),
    ServiceCategory(id: 'landscaper', name: 'Landscaper', icon: '🌿'),
  ];
}
