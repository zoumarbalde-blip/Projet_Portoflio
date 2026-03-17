import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/app_data.dart';
 
class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggle;
  const HomeScreen({super.key, required this.isDark, required this.onToggle});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _heroCtrl, _bodyCtrl;
  late Animation<double> _heroOp, _bodyOp;
  late Animation<Offset> _heroSlide, _bodySlide;
 
  bool get d    => widget.isDark;
  Color get bg    => d ? AppTheme.darkBg     : Colors.white;
  Color get textP => d ? AppTheme.darkText    : AppTheme.textPrimary;
  Color get textS => d ? AppTheme.darkTextSec : AppTheme.textSecondary;
  Color get cardBg=> d ? AppTheme.darkCard    : Colors.white;
  Color get bdr   => d ? AppTheme.darkBorder  : AppTheme.borderColor;
  Color get surf  => d ? AppTheme.darkSurface : AppTheme.lightGrey;
 
  @override
  void initState() {
    super.initState();
    _heroCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 750));
    _bodyCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 650));
    _heroOp    = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut));
    _heroSlide = Tween<Offset>(begin: const Offset(0, -0.2), end: Offset.zero).animate(CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOutCubic));
    _bodyOp    = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _bodyCtrl, curve: Curves.easeOut));
    _bodySlide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(CurvedAnimation(parent: _bodyCtrl, curve: Curves.easeOutCubic));
    _heroCtrl.forward();
    Future.delayed(const Duration(milliseconds: 350), () { if (mounted) _bodyCtrl.forward(); });
  }
 
  @override
  void dispose() { _heroCtrl.dispose(); _bodyCtrl.dispose(); super.dispose(); }
 
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bg,
    body: CustomScrollView(slivers: [
      SliverToBoxAdapter(child: _hero()),
      SliverToBoxAdapter(child: _body()),
    ]),
  );
 
  Widget _hero() => SlideTransition(position: _heroSlide,
    child: FadeTransition(opacity: _heroOp,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: d
                ? [const Color(0xFF0F172A), const Color(0xFF1E3A8A), const Color(0xFF1A56DB)]
                : [const Color(0xFF1A56DB), const Color(0xFF1E3A8A)],
            stops: d ? const [0.0, 0.5, 1.0] : const [0.0, 1.0],
          ),
        ),
        child: Stack(children: [
          Positioned(top: -30, right: -30,   child: _dot(180, 0.06)),
          Positioned(bottom: -50, left: -40, child: _dot(200, 0.04)),
          SafeArea(bottom: false, child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Top bar
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Portfolio', style: TextStyle(color: Color(0xFF93C5FD), fontSize: 13, fontWeight: FontWeight.w600)),
                GestureDetector(
                  onTap: widget.onToggle,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                    child: Icon(d ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: Colors.white, size: 18),
                  ),
                ),
              ]),
              const SizedBox(height: 24),
              // Avatar + name
              Row(children: [
                Container(
                  width: 78, height: 78,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.14), shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.35), width: 2.5),
                  ),
                  child: const Center(child: Text('IB',
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900))),
                ),
                const SizedBox(width: 16),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF10B981).withOpacity(0.35)),
                    ),
                    child: const Row(mainAxisSize: MainAxisSize.min, children: [
                      CircleAvatar(radius: 4, backgroundColor: Color(0xFF4ADE80)),
                      SizedBox(width: 6),
                      Text('Available', style: TextStyle(color: Color(0xFF86EFAC), fontSize: 11, fontWeight: FontWeight.w600)),
                    ]),
                  ),
                  const SizedBox(height: 6),
                  const Text('Iboune Oumar Baldé',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, height: 1.2)),
                ])),
              ]),
              const SizedBox(height: 14),
              const Text('Flutter & Mobile Developer',
                  style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 15, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              const Text('DEC — Computer Systems Technology',
                  style: TextStyle(color: Color(0xFF93C5FD), fontSize: 13)),
              const SizedBox(height: 20),
              Wrap(spacing: 8, runSpacing: 8,
                  children: ['Flutter', 'Dart', 'Firebase', 'Linux', 'SQL', 'Python']
                      .map((t) => _chip(t)).toList()),
            ]),
          )),
        ]),
      ),
    ),
  );
 
  Widget _body() => SlideTransition(position: _bodySlide,
    child: FadeTransition(opacity: _bodyOp,
      child: Column(children: [
        _stats(),
        _about(),
        _featured(),
        _timeline(),
        const SizedBox(height: 28),
      ]),
    ),
  );
 
  Widget _stats() => Container(
    color: surf,
    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
    child: Row(children: [
      _statCard('8+',  'Projects',  Icons.work_rounded,     AppTheme.primaryBlue),
      const SizedBox(width: 10),
      _statCard('2+',  'Years exp.',Icons.timeline_rounded, AppTheme.successGreen),
      const SizedBox(width: 10),
      _statCard('16',  'Skills',    Icons.code_rounded,     AppTheme.purple),
    ]),
  );
 
  Widget _statCard(String n, String label, IconData icon, Color color) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: bdr),
        boxShadow: [BoxShadow(color: color.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(children: [
        Container(padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 17)),
        const SizedBox(height: 7),
        Text(n,     style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: textS, fontWeight: FontWeight.w500)),
      ]),
    ),
  );
 
  Widget _about() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _sectionTitle('About Me'),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: d
              ? [AppTheme.darkCard, const Color(0xFF1E3A5F)]
              : [AppTheme.accentBlue, const Color(0xFFDBEAFE)]),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFBFDBFE).withOpacity(d ? 0.3 : 0.9)),
        ),
        child: Text(
          'Passionate about mobile development and computer systems, '
          'graduate of the DEC in Computer Systems Technology (TSI). '
          'I build high-performance Flutter apps with clean architecture, '
          'polished UI and the best user experience.',
          style: TextStyle(fontSize: 14, color: d ? AppTheme.darkText : AppTheme.darkBlue, height: 1.7),
        ),
      ),
    ]),
  );
 
  Widget _featured() {
    final items = AppData.projects.where((p) => p.featured).toList();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _sectionTitle('Featured Projects'),
        const SizedBox(height: 14),
        ...items.map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _ProjectCard(p: p, isDark: d),
        )),
      ]),
    );
  }
 
  Widget _timeline() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _sectionTitle('My Journey'),
      const SizedBox(height: 14),
      ...AppData.timeline.asMap().entries.map((e) =>
          _TimelineCard(item: e.value, isLast: e.key == AppData.timeline.length - 1, isDark: d)),
    ]),
  );
 
  Widget _sectionTitle(String t) => Row(children: [
    Container(width: 4, height: 20,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [AppTheme.primaryBlue, AppTheme.cyan],
              begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderRadius: BorderRadius.circular(2),
        )),
    const SizedBox(width: 10),
    Text(t, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: textP)),
  ]);
 
  Widget _chip(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.13), borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withOpacity(0.22)),
    ),
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
  );
 
  Widget _dot(double s, double o) => Container(
    width: s, height: s,
    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(o)),
  );
}
 
class _ProjectCard extends StatelessWidget {
  final ProjectModel p; final bool isDark;
  const _ProjectCard({required this.p, required this.isDark});
 
  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppTheme.darkCard    : Colors.white;
    final bdr    = isDark ? AppTheme.darkBorder  : AppTheme.borderColor;
    final textP  = isDark ? AppTheme.darkText    : AppTheme.textPrimary;
    final textS  = isDark ? AppTheme.darkTextSec : AppTheme.textSecondary;
 
    return Container(
      decoration: BoxDecoration(
        color: cardBg, borderRadius: BorderRadius.circular(18), border: Border.all(color: bdr),
        boxShadow: [BoxShadow(color: p.accentColor.withOpacity(0.08), blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: Padding(padding: const EdgeInsets.all(16),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 58, height: 58,
              decoration: BoxDecoration(color: p.bgColor, borderRadius: BorderRadius.circular(15)),
              child: Center(child: Text(p.emoji, style: const TextStyle(fontSize: 28)))),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(p.title,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: textP))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: p.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(p.category, style: TextStyle(fontSize: 10, color: p.accentColor, fontWeight: FontWeight.w700)),
              ),
            ]),
            const SizedBox(height: 5),
            Text(p.description, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12.5, color: textS, height: 1.45)),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 4,
                children: p.tags.map((t) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: isDark ? AppTheme.darkSurface : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(t, style: TextStyle(fontSize: 10.5, color: textS, fontWeight: FontWeight.w500)),
                )).toList()),
          ])),
        ]),
      ),
    );
  }
}
 
class _TimelineCard extends StatelessWidget {
  final TimelineItem item; final bool isLast; final bool isDark;
  const _TimelineCard({required this.item, required this.isLast, required this.isDark});
 
  @override
  Widget build(BuildContext context) {
    final textP  = isDark ? AppTheme.darkText    : AppTheme.textPrimary;
    final textS  = isDark ? AppTheme.darkTextSec : AppTheme.textSecondary;
    final cardBg = isDark ? AppTheme.darkCard    : Colors.white;
    final bdr    = isDark ? AppTheme.darkBorder  : AppTheme.borderColor;
 
    return IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SizedBox(width: 50, child: Column(children: [
        Container(width: 36, height: 36,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.12), shape: BoxShape.circle,
              border: Border.all(color: item.color.withOpacity(0.3), width: 1.5),
            ),
            child: Icon(item.icon, color: item.color, size: 17)),
        if (!isLast) Expanded(child: Container(width: 2,
            color: item.color.withOpacity(0.2),
            margin: const EdgeInsets.symmetric(vertical: 4))),
      ])),
      const SizedBox(width: 4),
      Expanded(child: Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: bdr)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Expanded(child: Text(item.title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: textP))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: item.color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(item.year, style: TextStyle(fontSize: 11, color: item.color, fontWeight: FontWeight.w700)),
              ),
            ]),
            const SizedBox(height: 3),
            Text(item.subtitle, style: TextStyle(fontSize: 12, color: item.color, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(item.description, style: TextStyle(fontSize: 12.5, color: textS, height: 1.5)),
          ]),
        ),
      )),
    ]));
  }
}