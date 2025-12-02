import 'package:flutter/material.dart';
import '../models/nav_item.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final navItems = NavItem.getNavItems();

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: navItems.map((navItem) {
          return _NavItemWidget(
            navItem: navItem,
            isActive: currentIndex == navItem.index,
            onTap: () => onTap(navItem.index),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItemWidget extends StatelessWidget {
  final NavItem navItem;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItemWidget({
    required this.navItem,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Image.asset(
        isActive ? navItem.assetActive : navItem.assetInactive,
        width: 28,
        height: 28,
      ),
    );
  }
}


