/// One link in the sidebar.
class SideItem {
  /// Creates the link.
  const SideItem(this.label, this.icon, this.path, {this.children = const []});

  /// Text.
  final String label;

  /// Icon file in `assets/icons`.
  final String icon;

  /// Route, empty for a group that only opens.
  final String path;

  /// Sub links.
  final List<SideItem> children;
}

/// A titled section of the sidebar.
class SideSection {
  /// Creates the section.
  const SideSection(this.title, this.items);

  /// Section title.
  final String title;

  /// Links.
  final List<SideItem> items;
}

/// The sidebar of the dashboard Figma file.
const List<SideSection> kSidebar = [
  SideSection('Store & Products', [
    SideItem('Dashboard', 'home_stroke', '/dashboard'),
    SideItem('Orders', 'order', '/orders'),
    SideItem(
      'Products Mgmt',
      'product',
      '',
      children: [
        SideItem('Products', 'item', '/products_list'),
        SideItem('Categories', 'category', '/categories'),
        SideItem('Labels', 'tag', '/lables'),
        SideItem('Tags', 'tags', '/tags'),
        SideItem('Brands', 'certificate', '/brand'),
        SideItem('Modifiers', 'sliders', '/modifiers'),
      ],
    ),
    SideItem('Stores Mgmt', 'stores', '', children: [SideItem('Market Settings', 'settings', '/market_settings'), SideItem('My Stores', 'shop', '/my_stores')]),
    SideItem(
      'Clients Mgmt',
      'profile_stroke',
      '',
      children: [SideItem('My Clients', 'profile_stroke_2', '/my_clients'), SideItem('Clients Groups', 'multi_select', '/clients_groups')],
    ),
    SideItem(
      'Loyalty',
      'gem',
      '',
      children: [
        SideItem('Offers', 'percent', '/offers'),
        SideItem('Points Systems', 'point', '/points_systems'),
        SideItem('Abandoned Carts', 'cart_off', '/abandoned_carts'),
        SideItem('Wish Lists', 'heart', '/wish_lists'),
      ],
    ),
  ]),
  SideSection('Payments', [
    SideItem('My Wallets', 'wallet', '/my_wallet'),
    SideItem('My Accounts', 'bank', '/my_accounts'),
    SideItem('Reports', 'trending_up', '/reports'),
  ]),
  SideSection('Management & Settings', [
    SideItem('Website Settings', 'language', '/soon/website_settings'),
    SideItem(
      'Basic Settings',
      'settings',
      '',
      children: [
        SideItem('Order Action Templates', 'ticket', '/order_action_templates'),
        SideItem('Delivery Areas', 'location', '/delivery_areas'),
        SideItem('Market General Settings', 'shop', '/soon/market_general_settings'),
        SideItem('Taxes', 'dollar', '/taxes'),
      ],
    ),
    SideItem('Users Mgmt', 'profile_stroke', '/users_management'),
    SideItem('Subscriptions', 'star_outline', '/soon/subscriptions'),
    SideItem('Services', 'rocket', '/soon/services'),
    SideItem('Help', 'help', '/soon/help'),
  ]),
];

/// The sidebar link that owns [path] (edit and add screens light up their
/// list page).
String sidebarPathFor(String path) {
  final slug = path.replaceFirst('/', '');
  const owners = {
    'add_order': 'orders',
    'edit_order': 'orders',
    'add_products_type1': 'products_list',
    'add_products_type2': 'products_list',
    'edit_lables': 'lables',
    'edit_tags': 'tags',
    'client_info': 'my_clients',
    'abandoned_carts_2': 'abandoned_carts',
    'my_wallet_2': 'my_wallet',
  };
  if (owners.containsKey(slug)) return '/${owners[slug]}';
  if (slug.startsWith('edit_products')) return '/products_list';
  if (slug.startsWith('edit_store')) return '/my_stores';
  final base = slug.replaceFirst(RegExp(r'_\d+$'), '');
  return '/$base';
}
