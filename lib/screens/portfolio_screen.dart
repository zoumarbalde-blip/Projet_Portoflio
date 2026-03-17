import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/app_data.dart';
 
class PortfolioScreen extends StatefulWidget {
  final bool isDark;
  const PortfolioScreen({super.key, required this.isDark});
  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}
 
class _PortfolioScreenState extends State<PortfolioScreen> {
  String _filter = 'All';
  final List<String> _filters = ['All', 'Flutter', 'Web', 'System'];
 
  bool get d => widget.isDark;
  Color get bg => d ? AppTheme.darkBg : Colors.white;
 
  List<ProjectModel> get _filtered {
    if (_filter == 'All') return AppData.projects;
    if (_filter == 'System') return AppData.projects.where((p) => p.category == 'System').toList();
    return AppData.projects.where((p) => p.category == _filter).toList();
  }
 
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bg,
    body: CustomScrollView(slivers: [
      SliverToBoxAdapter(child: _header()),
      SliverToBoxAdapter(child: _filterRow()),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        sliver: SliverList(delegate: SliverChildBuilderDelegate(
          (_, i) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _ProjectCard(p: _filtered[i], isDark: d, onTap: () => _openDetail(_filtered[i])),
          ),
          childCount: _filtered.length,
        )),
      ),
    ]),
  );
 
  Widget _header() => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: d ? [const Color(0xFF0F172A), const Color(0xFF1E3A8A)]
                  : [const Color(0xFF1A56DB), const Color(0xFF1E3A8A)],
      ),
    ),
    child: SafeArea(bottom: false, child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Projects', style: TextStyle(color: Color(0xFF93C5FD), fontSize: 13, fontWeight: FontWeight.w600)),
          SizedBox(height: 6),
          Text('My Portfolio', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        ]),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(20)),
          child: Text('${AppData.projects.length} projects',
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
        ),
      ]),
    )),
  );
 
  Widget _filterRow() => Container(
    color: bg,
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: _filters.map((f) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: GestureDetector(
          onTap: () => setState(() => _filter = f),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _filter == f ? AppTheme.primaryBlue : (d ? AppTheme.darkCard : Colors.white),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _filter == f ? AppTheme.primaryBlue : (d ? AppTheme.darkBorder : AppTheme.borderColor)),
            ),
            child: Text(f, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
                color: _filter == f ? Colors.white : (d ? AppTheme.darkTextSec : AppTheme.textSecondary))),
          ),
        ),
      )).toList()),
    ),
  );
 
  void _openDetail(ProjectModel p) => Navigator.push(context,
    PageRouteBuilder(
      pageBuilder: (_, __, ___) => _DetailScreen(p: p, isDark: d),
      transitionDuration: const Duration(milliseconds: 380),
      transitionsBuilder: (_, anim, __, child) => SlideTransition(
        position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: child,
      ),
    ),
  );
}
 
class _ProjectCard extends StatelessWidget {
  final ProjectModel p; final bool isDark; final VoidCallback onTap;
  const _ProjectCard({required this.p, required this.isDark, required this.onTap});
 
  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppTheme.darkCard    : Colors.white;
    final bdr    = isDark ? AppTheme.darkBorder  : AppTheme.borderColor;
    final textP  = isDark ? AppTheme.darkText    : AppTheme.textPrimary;
    final textS  = isDark ? AppTheme.darkTextSec : AppTheme.textSecondary;
 
    return Container(
      decoration: BoxDecoration(
        color: cardBg, borderRadius: BorderRadius.circular(18), border: Border.all(color: bdr),
        boxShadow: [BoxShadow(color: p.accentColor.withOpacity(0.07), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Material(color: Colors.transparent, borderRadius: BorderRadius.circular(18),
        child: InkWell(borderRadius: BorderRadius.circular(18), onTap: onTap,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(height: 80,
              decoration: BoxDecoration(color: p.bgColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(18))),
              child: Stack(children: [
                Positioned(right: -20, top: -20, child: Container(width: 100, height: 100,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: p.accentColor.withOpacity(0.1)))),
                Padding(padding: const EdgeInsets.all(16),
                    child: Row(children: [
                      Text(p.emoji, style: const TextStyle(fontSize: 32)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: p.accentColor.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                        child: Text(p.category, style: TextStyle(fontSize: 11, color: p.accentColor, fontWeight: FontWeight.w700)),
                      ),
                    ])),
              ]),
            ),
            Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p.title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: textP)),
              const SizedBox(height: 6),
              Text(p.description, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: textS, height: 1.5)),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: Wrap(spacing: 6, runSpacing: 6,
                    children: p.tags.map((t) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? AppTheme.darkSurface : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(t, style: TextStyle(fontSize: 11, color: textS, fontWeight: FontWeight.w500)),
                    )).toList())),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: p.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: Icon(Icons.arrow_forward_rounded, color: p.accentColor, size: 16),
                ),
              ]),
            ])),
          ]),
        ),
      ),
    );
  }
}
 
class _DetailScreen extends StatelessWidget {
  final ProjectModel p; final bool isDark;
  const _DetailScreen({required this.p, required this.isDark});
 
  @override
  Widget build(BuildContext context) {
    final bg     = isDark ? AppTheme.darkBg      : Colors.white;
    final cardBg = isDark ? AppTheme.darkCard    : Colors.white;
    final bdr    = isDark ? AppTheme.darkBorder  : AppTheme.borderColor;
    final textP  = isDark ? AppTheme.darkText    : AppTheme.textPrimary;
    final textS  = isDark ? AppTheme.darkTextSec : AppTheme.textSecondary;
 
    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 200, pinned: true, backgroundColor: p.accentColor,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: Container(color: p.bgColor,
              child: Stack(children: [
                Positioned(right: -40, top: -40, child: Container(width: 200, height: 200,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: p.accentColor.withOpacity(0.1)))),
                Center(child: Text(p.emoji, style: const TextStyle(fontSize: 70))),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(p.title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: textP))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: p.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Text(p.category, style: TextStyle(fontSize: 13, color: p.accentColor, fontWeight: FontWeight.w700)),
              ),
            ]),
            const SizedBox(height: 20),
            Text('Description', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: textS)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: bdr)),
              child: Text(p.longDescription, style: TextStyle(fontSize: 14, color: textP, height: 1.7)),
            ),
            const SizedBox(height: 20),
            Text('Technologies', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: textS)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8,
                children: p.tags.map((t) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: p.accentColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: p.accentColor.withOpacity(0.2)),
                  ),
                  child: Text(t, style: TextStyle(fontSize: 13, color: p.accentColor, fontWeight: FontWeight.w700)),
                )).toList()),
            const SizedBox(height: 28),
            SizedBox(width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.code_rounded, color: Colors.white, size: 20),
                  label: const Text('View source code', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: p.accentColor, padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0,
                  ),
                )),
            const SizedBox(height: 10),
            SizedBox(width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_rounded, color: p.accentColor, size: 18),
                  label: Text('Back', style: TextStyle(color: p.accentColor, fontSize: 14, fontWeight: FontWeight.w600)),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: BorderSide(color: p.accentColor.withOpacity(0.4)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                )),
            const SizedBox(height: 24),
          ]),
        )),
      ]),
    );
  }
}