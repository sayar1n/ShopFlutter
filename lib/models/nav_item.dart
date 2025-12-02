class NavItem {
  final int index;
  final String assetActive;
  final String assetInactive;

  const NavItem({
    required this.index,
    required this.assetActive,
    required this.assetInactive,
  });

  static List<NavItem> getNavItems() {
    return const [
      NavItem(
        index: 0,
        assetActive: 'assets/images/shop Active.png',
        assetInactive: 'assets/images/Shop.png',
      ),
      NavItem(
        index: 1,
        assetActive: 'assets/images/wishlist Active.png',
        assetInactive: 'assets/images/wishlist.png',
      ),
      NavItem(
        index: 2,
        assetActive: 'assets/images/Cart Active.png',
        assetInactive: 'assets/images/cart.png',
      ),
    ];
  }
}

