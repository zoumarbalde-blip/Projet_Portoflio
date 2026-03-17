import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'skills_screen.dart';
import 'portfolio_screen.dart';
import 'contact_screen.dart';
import '../theme/app_theme.dart';
 
class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});
  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}
 
class _MainNavigatorState extends State<MainNavigator> {
  int _index = 0;
  bool _isDark = false;
  void _toggleTheme() => setState(() => _isDark = !_isDark);
 
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
      child: Builder(builder: (ctx) {
        final dark   = Theme.of(ctx).brightness == Brightness.dark;
        final navBg  = dark ? AppTheme.darkSurface : Colors.white;
        final border = dark ? AppTheme.darkBorder   : AppTheme.borderColor;
        final unsel  = dark ? AppTheme.darkTextSec  : AppTheme.greyText;
 
        final screens = [
          HomeScreen(isDark: dark, onToggle: _toggleTheme),
          SkillsScreen(isDark: dark),
          PortfolioScreen(isDark: dark),
          ContactScreen(isDark: dark),
        ];
 
        return Scaffold(
          body: IndexedStack(index: _index, children: screens),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: navBg,
              border: Border(top: BorderSide(color: border, width: 0.8)),
              boxShadow: [BoxShadow(
                color: AppTheme.primaryBlue.withOpacity(0.07),
                blurRadius: 16, offset: const Offset(0, -3),
              )],
            ),
            child: BottomNavigationBar(
              currentIndex: _index,
              onTap: (i) => setState(() => _index = i),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              selectedItemColor: AppTheme.primaryBlue,
              unselectedItemColor: unsel,
              selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
              unselectedLabelStyle: const TextStyle(fontSize: 11),
              elevation: 0,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home_outlined),          activeIcon: Icon(Icons.home_rounded),    label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.star_outline_rounded),   activeIcon: Icon(Icons.star_rounded),    label: 'Skills'),
                BottomNavigationBarItem(icon: Icon(Icons.work_outline_rounded),   activeIcon: Icon(Icons.work_rounded),    label: 'Projects'),
                BottomNavigationBarItem(icon: Icon(Icons.person_outline_rounded), activeIcon: Icon(Icons.person_rounded),  label: 'Contact'),
              ],
            ),
          ),
        );
      }),
    );
  }
}