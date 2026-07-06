import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../../core/constants/appAssets/icons/app_icons.dart';
import '../../core/theme/app_color_scheme.dart';
import '../../core/widgets/app_svg_icon.dart';
import '../home/presentation/screen/add_task_screen.dart';
import '../home/presentation/screen/home_screen.dart';
import '../profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _pageController = PageController();
  final _navKey = GlobalKey<CurvedNavigationBarState>();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentIndex = index);
    _notchControllerSync(index);
  }

  void _notchControllerSync(int index) {
    _navKey.currentState?.setPage(index);
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Widget _homeNavIcon(BuildContext context, bool isActive) {
    final colors = context.appColors;
    return AppSvgIcon(
      assetPath: isActive ? context.homeActiveIcon : AppIcons.homeInactive,
      size: 28,
      color: isActive ? colors.onPrimary : colors.textSecondary,
    );
  }

  Widget _profileNavIcon(BuildContext context, bool isActive) {
    final colors = context.appColors;
    return AppSvgIcon(
      assetPath: AppIcons.profile,
      size: 28,
      color: isActive ? colors.onPrimary : colors.textSecondary,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      extendBody: true,
      backgroundColor: colors.background,
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: const [
          HomeScreen(),
          AddTaskScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        key: _navKey,
        index: _currentIndex,
        height: 60,
        backgroundColor: colors.background,
        color: colors.surface,
        buttonBackgroundColor: colors.primary,
        animationDuration: const Duration(milliseconds: 300),
        items: [
          _homeNavIcon(context, _currentIndex == 0),
          Icon(
            _currentIndex == 1 ? Icons.add_circle : Icons.add_circle_outline,
            size: 28,
            color: _currentIndex == 1 ? colors.onPrimary : colors.textSecondary,
          ),
          _profileNavIcon(context, _currentIndex == 2),
        ],
        onTap: _onTabSelected,
      ),
    );
  }
}
