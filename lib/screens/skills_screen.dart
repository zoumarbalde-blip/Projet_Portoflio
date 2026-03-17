import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/app_data.dart';
 
class _Cat {
  final String name;
  final IconData icon;
  final Color color;
  final String desc;
  const _Cat(this.name, this.icon, this.color, this.desc);
}
 
const List<_Cat> _cats = [
  _Cat('All',          Icons.grid_view_rounded,      Color(0xFF1A56DB), 'All skills'),
  _Cat('Networks',     Icons.network_check_rounded,  Color(0xFF1A56DB), 'TCP/IP · Cisco · VLAN · DHCP · DNS'),
  _Cat('Security',     Icons.security_rounded,       Color(0xFFEF4444), 'Firewall · VPN · SSH · Wireshark'),
  _Cat('Database',     Icons.storage_rounded,        Color(0xFF0891B2), 'MySQL · SQLite · PostgreSQL · Firebase'),
  _Cat('Sys Admin',    Icons.terminal_rounded,       Color(0xFFEA580C), 'Linux · Windows Server · Bash · VMware'),
  _Cat('Programming',  Icons.code_rounded,           Color(0xFF8B5CF6), 'Flutter · Python · HTML/CSS · JS'),
];
 
class SkillsScreen extends StatefulWidget {
  final bool isDark;
  const SkillsScreen({super.key, required this.isDark});
  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}
 
class _SkillsScreenState extends State<SkillsScreen> with TickerProviderStateMixin {
  late AnimationController _barCtrl;
  late Animation<double> _barAnim;
  int _catIdx = 0;
 
  bool get d      => widget.isDark;
  Color get bg    => d ? AppTheme.darkBg     : Colors.white;
  Color get textP => d ? AppTheme.darkText    : AppTheme.textPrimary;
  Color get textS => d ? AppTheme.darkTextSec : AppTheme.textSecondary;
  Color get cardBg=> d ? AppTheme.darkCard    : Colors.white;
  Color get bdr   => d ? AppTheme.darkBorder  : AppTheme.borderColor;
  Color get surf  => d ? AppTheme.darkSurface : AppTheme.lightGrey;
 
  @override
  void initState() {
    super.initState();
    _barCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300));
    _barAnim = CurvedAnimation(parent: _barCtrl, curve: Curves.easeOutCubic);
    Future.delayed(const Duration(milliseconds: 250), () { if (mounted) _barCtrl.forward(); });
  }
 
  @override
  void dispose() { _barCtrl.dispose(); super.dispose(); }
 
  void _select(int i) {
    setState(() => _catIdx = i);
    _barCtrl.reset();
    _barCtrl.forward();
  }
 
  // Match category names from app_data.dart
  String _dataCat(String uiCat) {
    switch (uiCat) {
      case 'Networks':    return 'Networks';
      case 'Security':    return 'Security';
      case 'Database':    return 'Database';
      case 'Sys Admin':   return 'Sys Admin';
      case 'Programming': return 'Programming';
      default:            return uiCat;
    }
  }
 
  List<SkillModel> get _visible => _catIdx == 0
      ? AppData.skills
      : AppData.skills.where((s) => s.category == _dataCat(_cats[_catIdx].name)).toList();
 
  int    _count(String c) => AppData.skills.where((s) => s.category == _dataCat(c)).length;
  double _avg(String c) {
    final l = AppData.skills.where((s) => s.category == _dataCat(c)).toList();
    return l.isEmpty ? 0 : l.map((s) => s.level).reduce((a, b) => a + b) / l.length;
  }
 
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bg,
    body: CustomScrollView(slivers: [
      SliverToBoxAdapter(child: _header()),
      SliverToBoxAdapter(child: _formation()),
      SliverToBoxAdapter(child: _overview()),
      SliverToBoxAdapter(child: _filters()),
      SliverToBoxAdapter(child: _skillsList()),
      SliverToBoxAdapter(child: _softSkills()),
      const SliverToBoxAdapter(child: SizedBox(height: 32)),
    ]),
  );
 
  Widget _header() => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: d ? [const Color(0xFF0F172A), const Color(0xFF1E3A8A)]
                  : [const Color(0xFF1A56DB), const Color(0xFF1E3A8A)],
      ),
    ),
    child: SafeArea(bottom: false, child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.verified_rounded, color: Color(0xFF93C5FD), size: 13),
            SizedBox(width: 5),
            Text('IT Skills · DEC TSI', style: TextStyle(color: Color(0xFF93C5FD), fontSize: 12, fontWeight: FontWeight.w600)),
          ]),
        ),
        const SizedBox(height: 12),
        const Text('My Expertise', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        const Text('Networks · Security · Database\nSys Admin · Development',
            style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 13, height: 1.55)),
      ]),
    )),
  );
 
  Widget _formation() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: d
            ? [AppTheme.darkCard, const Color(0xFF1E3A5F)]
            : [const Color(0xFFEFF6FF), const Color(0xFFDBEAFE)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFDBFE).withOpacity(d ? 0.3 : 0.9)),
      ),
      child: Row(children: [
        Container(width: 48, height: 48,
            decoration: BoxDecoration(color: AppTheme.primaryBlue.withOpacity(0.12), borderRadius: BorderRadius.circular(13)),
            child: const Icon(Icons.school_rounded, color: AppTheme.primaryBlue, size: 24)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('DEC — Computer Systems Technology',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800,
                  color: d ? AppTheme.darkText : AppTheme.darkBlue)),
          const SizedBox(height: 3),
          Text('${AppData.skills.length} skills · 5 IT domains',
              style: const TextStyle(fontSize: 12, color: AppTheme.lightBlue, fontWeight: FontWeight.w600)),
        ])),
      ]),
    ),
  );
 
  Widget _overview() {
    final domains = [
      ('Networks',    _cats[1].color, Icons.network_check_rounded),
      ('Security',    _cats[2].color, Icons.security_rounded),
      ('Database',    _cats[3].color, Icons.storage_rounded),
      ('Sys Admin',   _cats[4].color, Icons.terminal_rounded),
      ('Programming', _cats[5].color, Icons.code_rounded),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _label('Overview', Icons.bar_chart_rounded),
        const SizedBox(height: 12),
        SizedBox(height: 88,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: domains.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final dom = domains[i];
              final avg = (_avg(dom.$1) * 100).round();
              return Container(
                width: 108, padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: bdr),
                  boxShadow: [BoxShadow(color: dom.$2.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Icon(dom.$3, color: dom.$2, size: 20),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('$avg%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: dom.$2)),
                    Text(dom.$1, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 10, color: textS, fontWeight: FontWeight.w500)),
                  ]),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }
 
  Widget _filters() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _label('Filter by domain', Icons.filter_list_rounded),
      const SizedBox(height: 12),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: List.generate(_cats.length, (i) {
          final cat = _cats[i];
          final sel = _catIdx == i;
          final lbl = i == 0
              ? 'All (${AppData.skills.length})'
              : '${cat.name} (${_count(cat.name)})';
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _select(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                decoration: BoxDecoration(
                  color: sel ? cat.color : cardBg,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: sel ? cat.color : bdr),
                  boxShadow: sel ? [BoxShadow(color: cat.color.withOpacity(0.28), blurRadius: 8, offset: const Offset(0, 3))] : [],
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(cat.icon, size: 13, color: sel ? Colors.white : textS),
                  const SizedBox(width: 6),
                  Text(lbl, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: sel ? Colors.white : textS)),
                ]),
              ),
            ),
          );
        })),
      ),
      if (_catIdx > 0) Padding(
        padding: const EdgeInsets.only(top: 8, left: 4),
        child: Text(_cats[_catIdx].desc,
            style: TextStyle(fontSize: 12, color: _cats[_catIdx].color, fontWeight: FontWeight.w600)),
      ),
    ]),
  );
 
  Widget _skillsList() {
    final visible = _visible;
    if (_catIdx == 0) {
      final Map<String, List<SkillModel>> grouped = {};
      for (final s in visible) { grouped.putIfAbsent(s.category, () => []).add(s); }
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _label('All Skills', Icons.list_alt_rounded),
          const SizedBox(height: 14),
          ...grouped.entries.map((e) {
            final cat = _cats.firstWhere((c) => _dataCat(c.name) == e.key, orElse: () => _cats[1]);
            return _GroupBlock(catName: e.key, catIcon: cat.icon, catColor: cat.color,
                skills: e.value, anim: _barAnim, isDark: d);
          }),
        ]),
      );
    }
    final cat = _cats[_catIdx];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _label('${cat.name} · ${visible.length} skills', cat.icon),
        const SizedBox(height: 14),
        _SkillsBlock(skills: visible, anim: _barAnim, isDark: d),
      ]),
    );
  }
 
  Widget _softSkills() {
    final items = [
      (Icons.group_rounded,            'Teamwork',       const Color(0xFF1A56DB)),
      (Icons.psychology_rounded,       'Problem solving',const Color(0xFF7C3AED)),
      (Icons.auto_stories_rounded,     'Tech watch',     const Color(0xFF10B981)),
      (Icons.chat_rounded,             'Communication',  const Color(0xFF06B6D4)),
      (Icons.sync_rounded,             'Adaptability',   const Color(0xFFF59E0B)),
      (Icons.self_improvement_rounded, 'Autonomy',       const Color(0xFFEC4899)),
      (Icons.lightbulb_rounded,        'Curiosity',      const Color(0xFF0EA5E9)),
      (Icons.handshake_rounded,        'Reliability',    const Color(0xFFEA580C)),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _label('Soft Skills', Icons.emoji_people_rounded),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.95),
          itemCount: items.length,
          itemBuilder: (_, i) {
            final s = items[i];
            return Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(13), border: Border.all(color: bdr)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: s.$3.withOpacity(0.12), shape: BoxShape.circle),
                    child: Icon(s.$1, color: s.$3, size: 17)),
                const SizedBox(height: 5),
                Text(s.$2, textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: textP, height: 1.3)),
              ]),
            );
          },
        ),
      ]),
    );
  }
 
  Widget _label(String text, IconData icon) => Row(children: [
    Container(width: 4, height: 18,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [AppTheme.primaryBlue, AppTheme.cyan],
              begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderRadius: BorderRadius.circular(2),
        )),
    const SizedBox(width: 8),
    Icon(icon, size: 16, color: AppTheme.primaryBlue),
    const SizedBox(width: 6),
    Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: textP)),
  ]);
}
 
class _GroupBlock extends StatelessWidget {
  final String catName; final IconData catIcon; final Color catColor;
  final List<SkillModel> skills; final Animation<double> anim; final bool isDark;
  const _GroupBlock({required this.catName, required this.catIcon, required this.catColor,
      required this.skills, required this.anim, required this.isDark});
 
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: catColor.withOpacity(0.08), borderRadius: BorderRadius.circular(10),
        border: Border.all(color: catColor.withOpacity(0.18)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(catIcon, size: 14, color: catColor),
        const SizedBox(width: 7),
        Text(catName, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: catColor)),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: catColor.withOpacity(0.15), borderRadius: BorderRadius.circular(7)),
          child: Text('${skills.length}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: catColor)),
        ),
      ]),
    ),
    const SizedBox(height: 10),
    _SkillsBlock(skills: skills, anim: anim, isDark: isDark),
    const SizedBox(height: 16),
  ]);
}
 
class _SkillsBlock extends StatelessWidget {
  final List<SkillModel> skills; final Animation<double> anim; final bool isDark;
  const _SkillsBlock({required this.skills, required this.anim, required this.isDark});
 
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: isDark ? AppTheme.darkCard : Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: isDark ? AppTheme.darkBorder : AppTheme.borderColor),
    ),
    child: Column(children: List.generate(skills.length, (i) {
      final isLast = i == skills.length - 1;
      return AnimatedBuilder(animation: anim,
          builder: (_, __) => _SkillRow(skill: skills[i], animLevel: anim.value * skills[i].level,
              isLast: isLast, isDark: isDark));
    })),
  );
}
 
class _SkillRow extends StatelessWidget {
  final SkillModel skill; final double animLevel; final bool isLast; final bool isDark;
  const _SkillRow({required this.skill, required this.animLevel, required this.isLast, required this.isDark});
 
  String get _badge {
    if (skill.level >= 0.85) return 'Expert';
    if (skill.level >= 0.75) return 'Advanced';
    if (skill.level >= 0.63) return 'Intermediate';
    return 'Beginner';
  }
  Color get _badgeColor {
    if (skill.level >= 0.85) return const Color(0xFF10B981);
    if (skill.level >= 0.75) return const Color(0xFF1A56DB);
    if (skill.level >= 0.63) return const Color(0xFFF59E0B);
    return const Color(0xFF9CA3AF);
  }
 
  @override
  Widget build(BuildContext context) {
    final textP  = isDark ? AppTheme.darkText    : AppTheme.textPrimary;
    final divC   = isDark ? AppTheme.darkBorder  : AppTheme.borderColor;
    final trackC = isDark ? AppTheme.darkSurface : AppTheme.lightGrey;
    final pct    = (skill.level * 100).round();
 
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(border: isLast ? null : Border(bottom: BorderSide(color: divC, width: 0.7))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 36, height: 36,
              decoration: BoxDecoration(color: skill.color.withOpacity(0.10), borderRadius: BorderRadius.circular(10)),
              child: Icon(skill.icon, color: skill.color, size: 18)),
          const SizedBox(width: 12),
          Expanded(child: Text(skill.name, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: textP))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(color: _badgeColor.withOpacity(0.11), borderRadius: BorderRadius.circular(7)),
            child: Text(_badge, style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: _badgeColor)),
          ),
          const SizedBox(width: 8),
          SizedBox(width: 34, child: Text('$pct%', textAlign: TextAlign.right,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: skill.color))),
        ]),
        const SizedBox(height: 10),
        Stack(children: [
          Container(height: 7, decoration: BoxDecoration(color: trackC, borderRadius: BorderRadius.circular(6))),
          FractionallySizedBox(widthFactor: animLevel,
            child: Container(height: 7,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [skill.color.withOpacity(0.65), skill.color]),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ]),
      ]),
    );
  }
}