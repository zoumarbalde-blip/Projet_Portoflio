import 'package:flutter/material.dart';
 
// ═══════════════════════════════════════════════════════════════════
// MODELS
// ═══════════════════════════════════════════════════════════════════
 
class ProjectModel {
  final String title;
  final String description;
  final String longDescription;
  final String category;
  final List<String> tags;
  final String emoji;
  final Color bgColor;
  final Color accentColor;
  final bool featured;
  const ProjectModel({
    required this.title, required this.description, required this.longDescription,
    required this.category, required this.tags, required this.emoji,
    required this.bgColor, required this.accentColor, this.featured = false,
  });
}
 
class SkillModel {
  final String name;
  final double level;
  final String category;
  final Color color;
  final IconData icon;
  const SkillModel({
    required this.name, required this.level, required this.category,
    required this.color, required this.icon,
  });
}
 
class TimelineItem {
  final String year;
  final String title;
  final String subtitle;
  final String description;
  final Color color;
  final IconData icon;
  const TimelineItem({
    required this.year, required this.title, required this.subtitle,
    required this.description, required this.color, required this.icon,
  });
}
 
// ═══════════════════════════════════════════════════════════════════
// DATA
// ═══════════════════════════════════════════════════════════════════
 
class AppData {
 
  static const List<ProjectModel> projects = [
    ProjectModel(
      title: 'Pharmacy App',
      description: 'Complete pharmacy management: stock, prescriptions & clients.',
      longDescription: 'Full Flutter application for pharmacy management. '
          'Features: medicine stock tracking, prescription management, '
          'client history, low stock alerts, sales reports and secure authentication.',
      category: 'Flutter', tags: ['Flutter', 'Firebase', 'GetX', 'SQLite'],
      emoji: '💊', bgColor: Color(0xFFEFF6FF), accentColor: Color(0xFF1A56DB), featured: true,
    ),
    ProjectModel(
      title: 'Student Management',
      description: 'School system with grades, attendance & timetables.',
      longDescription: 'Mobile app for educational institutions. '
          'Student management, grades, report cards, timetables, attendance '
          'and teacher-parent communication.',
      category: 'Flutter', tags: ['Flutter', 'Firebase', 'Provider', 'PDF'],
      emoji: '🎓', bgColor: Color(0xFFF0FDF4), accentColor: Color(0xFF10B981), featured: true,
    ),
    ProjectModel(
      title: 'Mobile Portfolio',
      description: 'Flutter portfolio with animations & custom theme.',
      longDescription: 'Professional Flutter portfolio with smooth animations, '
          'light/dark theme, bottom navigation and full project & skills showcase.',
      category: 'Flutter', tags: ['Flutter', 'Dart', 'Animations'],
      emoji: '📱', bgColor: Color(0xFFFFF7ED), accentColor: Color(0xFFF59E0B), featured: true,
    ),
    ProjectModel(
      title: 'Mobile E-Commerce',
      description: 'Online store with cart, payment & order tracking.',
      longDescription: 'Full e-commerce app: product catalog, cart management, '
          'mobile payment, real-time order tracking and push notifications.',
      category: 'Flutter', tags: ['Flutter', 'REST API', 'Stripe', 'FCM'],
      emoji: '🛒', bgColor: Color(0xFFFDF4FF), accentColor: Color(0xFF7C3AED),
    ),
    ProjectModel(
      title: 'Analytics Dashboard',
      description: 'Interactive dashboard with real-time charts.',
      longDescription: 'Analytics dashboard with fl_chart, real-time Firebase data, '
          'custom filters, PDF export and smart notifications.',
      category: 'Flutter', tags: ['Flutter', 'Charts', 'Firebase', 'PDF'],
      emoji: '📊', bgColor: Color(0xFFECFDF5), accentColor: Color(0xFF06B6D4),
    ),
    ProjectModel(
      title: 'Instant Messaging',
      description: 'Real-time chat with files, statuses & voice calls.',
      longDescription: 'Real-time Firebase messaging, file & image sharing, '
          'read receipts, FCM push notifications and WebRTC voice calls.',
      category: 'Flutter', tags: ['Flutter', 'Firebase', 'WebRTC', 'FCM'],
      emoji: '💬', bgColor: Color(0xFFFEF2F2), accentColor: Color(0xFFEC4899),
    ),
    ProjectModel(
      title: 'Business Website',
      description: 'Responsive website for a local business.',
      longDescription: 'Responsive showcase website: modern design, photo gallery, '
          'contact form, Google Maps and SEO optimization.',
      category: 'Web', tags: ['HTML', 'CSS', 'JavaScript', 'SEO'],
      emoji: '🌐', bgColor: Color(0xFFF0F9FF), accentColor: Color(0xFF0EA5E9),
    ),
    ProjectModel(
      title: 'Enterprise LAN Network',
      description: 'Design & simulation of enterprise network with VLAN.',
      longDescription: 'Enterprise LAN network design: inter-VLAN routing, ACL security, '
          'DHCP/DNS servers, redundancy and Cisco Packet Tracer simulation.',
      category: 'System', tags: ['Cisco', 'VLAN', 'Routing', 'Packet Tracer'],
      emoji: '🖥️', bgColor: Color(0xFFFFF8F0), accentColor: Color(0xFFF97316),
    ),
  ];
 
  // categories: 'Networks' | 'Security' | 'Database' | 'Sys Admin' | 'Programming'
  static const List<SkillModel> skills = [
    SkillModel(name: 'TCP/IP · Routing',      level: 0.82, category: 'Networks',     color: Color(0xFF1A56DB), icon: Icons.router_rounded),
    SkillModel(name: 'Cisco / Packet Tracer', level: 0.78, category: 'Networks',     color: Color(0xFF1A56DB), icon: Icons.network_check_rounded),
    SkillModel(name: 'VLAN · DHCP · DNS',     level: 0.75, category: 'Networks',     color: Color(0xFF3B82F6), icon: Icons.lan_rounded),
    SkillModel(name: 'Firewall · ACL',        level: 0.70, category: 'Security',     color: Color(0xFFEF4444), icon: Icons.security_rounded),
    SkillModel(name: 'VPN · SSH',             level: 0.68, category: 'Security',     color: Color(0xFFDC2626), icon: Icons.vpn_lock_rounded),
    SkillModel(name: 'Wireshark',             level: 0.65, category: 'Security',     color: Color(0xFFF87171), icon: Icons.wifi_tethering_rounded),
    SkillModel(name: 'MySQL · PostgreSQL',    level: 0.78, category: 'Database',     color: Color(0xFF0891B2), icon: Icons.storage_rounded),
    SkillModel(name: 'SQLite',                level: 0.82, category: 'Database',     color: Color(0xFF0E7490), icon: Icons.table_chart_rounded),
    SkillModel(name: 'Firebase Firestore',    level: 0.80, category: 'Database',     color: Color(0xFFF59E0B), icon: Icons.whatshot_rounded),
    SkillModel(name: 'Linux · Bash',          level: 0.85, category: 'Sys Admin',    color: Color(0xFFEA580C), icon: Icons.terminal_rounded),
    SkillModel(name: 'Windows Server',        level: 0.70, category: 'Sys Admin',    color: Color(0xFFF97316), icon: Icons.dns_rounded),
    SkillModel(name: 'VMware · VirtualBox',   level: 0.72, category: 'Sys Admin',    color: Color(0xFFEB8C1A), icon: Icons.computer_rounded),
    SkillModel(name: 'Flutter / Dart',        level: 0.90, category: 'Programming',  color: Color(0xFF8B5CF6), icon: Icons.phone_android_rounded),
    SkillModel(name: 'Python',                level: 0.72, category: 'Programming',  color: Color(0xFF7C3AED), icon: Icons.code_rounded),
    SkillModel(name: 'HTML · CSS · JS',       level: 0.80, category: 'Programming',  color: Color(0xFF6D28D9), icon: Icons.web_rounded),
    SkillModel(name: 'Java',                  level: 0.65, category: 'Programming',  color: Color(0xFFA78BFA), icon: Icons.coffee_rounded),
  ];
 
  static const List<TimelineItem> timeline = [
    TimelineItem(
      year: '2024', title: 'Flutter Developer',
      subtitle: 'Personal projects & freelance',
      description: 'Building Flutter mobile apps for clients. Specialization in Firebase and GetX architecture.',
      color: Color(0xFF1A56DB), icon: Icons.phone_android_rounded,
    ),
    TimelineItem(
      year: '2023', title: 'DEC Graduated',
      subtitle: 'DEC — Computer Systems Technology',
      description: 'Obtained the DEC diploma in Computer Systems Technology (TSI). Specialization in networking, Linux and development.',
      color: Color(0xFF10B981), icon: Icons.school_rounded,
    ),
    TimelineItem(
      year: '2022', title: 'Flutter Training',
      subtitle: 'Mobile development certification',
      description: 'Intensive Flutter/Dart training, Firebase, MVC architecture and Google Play Store publishing.',
      color: Color(0xFF7C3AED), icon: Icons.star_rounded,
    ),
    TimelineItem(
      year: '2021', title: 'Started DEC TSI',
      subtitle: 'Start of higher education',
      description: 'Beginning of the DEC in Computer Systems Technology. Discovered networking, Linux and programming.',
      color: Color(0xFFF59E0B), icon: Icons.rocket_launch_rounded,
    ),
  ];
}