import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/enums/order_state.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/core/data/models/order.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/models/wallet_transaction.dart';

/// Mock data copied from the Figma file. UI-only phase: no backend yet.
abstract final class MockCatalog {
  static const String _teaText =
      'tea is said to have a host of health benefits, and it has definitely been my go-to when I’m feeling under the weather. It may help you reduce inflammation, serve as a good source of vitamins A and C, and lower blood pressure and cholesterol.';
  static const String _breadText =
      'Sourdough is a leavened bread that rises during its creation. But it is not made with commercial yeast. Instead, it is created using wild yeast and lactic acid bacteria that are naturally present in flour.';

  static const List<ProductOption> _sizes = [
    ProductOption(id: 's', name: 'Small', price: 2.4),
    ProductOption(id: 'm', name: 'Medium', price: 3.4),
    ProductOption(id: 'l', name: 'Large', price: 4.4),
  ];
  static const List<ProductOption> _extras = [
    ProductOption(id: 'latte', name: 'More Latte', price: 2.4),
    ProductOption(id: 'straw', name: 'Struberry', price: 3.4),
    ProductOption(id: 'milk', name: 'Milk', price: 4.4),
  ];

  static Product _p(String id, String shop, String name, String image, {double price = 2.01, int? off, String description = _teaText}) => Product(
    id: id,
    shopId: shop,
    name: name,
    image: image,
    price: price,
    discountPercent: off,
    oldPrice: off == null ? null : 4.5,
    description: description,
    variations: _sizes,
    additions: _extras,
  );

  static final List<Product> chineseDrinks = [
    _p('jiuniang', 'chinese', 'Jiuniang uniang chinese hinese drink', AppAssets.drinkJiuniangImage, off: 20),
    _p('chrysanthemum', 'chinese', 'Chrysanthemum drinke with strawberry', AppAssets.bubbleTeaImage, price: 3.9, off: 20),
    _p('coconut', 'chinese', 'Coconut Milk with ace', AppAssets.coconutMilkImage, off: 20),
    _p('soybean', 'chinese', 'Soybean Milk with pices', AppAssets.soybeanMilkImage, off: 20),
    _p('chrys_tea', 'chinese', 'Chrysanthemum Tea', AppAssets.chrysanthemumTeaImage, off: 20),
    _p('pearl', 'chinese', 'Pearl Milk Tea', AppAssets.pearlMilkTeaImage, off: 20),
  ];

  static final List<Product> chineseCheeses = [
    _p('chechil', 'chinese', 'Chechil Cheese from Armenia is an Asian', AppAssets.cheeseChechilImage, off: 20),
    _p('motal', 'chinese', 'Motal Cheese prepared from pure goat’s milk', AppAssets.cheeseMotalImage),
  ];

  static final List<Product> bakery = [
    _p('bread_fresh', 'organic', 'Bakery different types of fresh bread on the table', AppAssets.breadBrownImage, off: 20, description: _breadText),
    _p('bread_brazil', 'organic', 'Homemade brazilian wholemeal breads', AppAssets.breadLoafImage, description: _breadText),
    _p('cookies', 'organic', 'Bowl with rain cookies in brazil known', AppAssets.donutsImage, description: _breadText),
    _p('croissant', 'organic', 'Butter croissants baked this morning', AppAssets.croissantsImage, description: _breadText),
    _p('babka', 'organic', 'Chocolate babka with a soft swirl', AppAssets.babkaImage, description: _breadText),
  ];

  static final List<Product> meat = [
    _p('meat_labels', 'organic', 'High Quality Print Frozen Meat Labels', AppAssets.meatPackImage, description: _breadText),
    _p('foodlink', 'organic', 'Foodlink is a proud Ugandan business started from humble beginnings', AppAssets.meatBurgerPackImage, description: _breadText),
    _p('brands', 'organic', 'brands’ new goal is to bring people together', AppAssets.meatBoardImage, description: _breadText),
    _p('chicken', 'organic', 'Fresh frozen whole chicken', AppAssets.frozenChickenImage, description: _breadText),
  ];

  static final List<Product> kfcMeals = [
    for (final (i, img) in [AppAssets.kfcMeal1Image, AppAssets.kfcMeal2Image, AppAssets.kfcMeal3Image, AppAssets.kfcMeal4Image].indexed)
      _p('kfc_$i', 'kfc', 'KFC is Bringing Back mais', img, off: i.isEven ? 20 : null),
  ];

  static final List<Product> appleProducts = [
    _p('mbp13', 'apple', 'Apple MacBook Pro 13-Inch (2020)', AppAssets.macbookPro13Image, price: 1000.41, off: 20),
    _p('mbpm1', 'apple', 'Apple Macbook Pro M1 13 Inch 2020', AppAssets.macbookProM1Image, price: 2000, off: 20),
  ];

  static final List<Product> wishDrinks = [
    _p('limeade', 'chinese', 'Strawberry Limeade', AppAssets.drinkStrawberryLimeadeImage, off: 20),
    _p('jiuniang_rice', 'chinese', 'Jiuniang uniang chinese hinese drink', AppAssets.drinkJiuniangRiceImage),
    _p('melon', 'chinese', 'Melon Sorbet Float', AppAssets.drinkMelonFloatImage, off: 20),
    _p('melon2', 'chinese', 'Melon Sorbet Float', AppAssets.drinkMelonFloat2Image, off: 20),
  ];

  static final List<Product> fruits = [
    _p('blueberries', 'organic', 'Blueberries', AppAssets.blueberriesImage, off: 20, description: _breadText),
    _p('strawberries', 'organic', 'Strawberries', AppAssets.strawberriesImage, description: _breadText),
  ];

  static final List<Shop> shops = [
    Shop(
      id: 'chinese',
      name: 'Chinese',
      kindLabel: '(Food)',
      tags: 'Fish, Rice, Wheat, Noodles',
      kind: ShopKind.food,
      logo: AppAssets.chineseLogoImage,
      cover: AppAssets.chineseCoverImage,
      rateLabel: 'Amazing',
      tabs: const ['Drinks', 'Cheeses', 'Pork ribs', 'Babaocai', 'Smoked plum'],
      sections: [
        ShopSection(name: 'Drinks', products: chineseDrinks),
        ShopSection(name: 'Cheeses', products: chineseCheeses),
      ],
    ),
    Shop(
      id: 'kfc',
      name: 'KFC',
      kindLabel: '(Food)',
      tags: 'Fish, Rice, Wheat..',
      kind: ShopKind.food,
      logo: AppAssets.kfcLogoImage,
      cover: AppAssets.kfcMeal3Image,
      featured: true,
      tabs: const ['Meals', 'Buckets'],
      sections: [ShopSection(name: 'Meals', products: kfcMeals)],
    ),
    Shop(
      id: 'street',
      name: 'Street food',
      kindLabel: '(Food)',
      tags: 'Falafel, Potato..',
      kind: ShopKind.food,
      logo: AppAssets.streetFoodLogoImage,
      cover: AppAssets.subSandwichImage,
      minutes: 30,
      sections: [ShopSection(name: 'Meals', products: kfcMeals)],
    ),
    Shop(
      id: 'burger',
      name: 'Done.burger& more',
      kindLabel: '(Food)',
      tags: 'Burger, freet..',
      kind: ShopKind.food,
      logo: AppAssets.burgerLogoImage,
      cover: AppAssets.subGrillImage,
      rateLabel: 'Good',
      sections: [ShopSection(name: 'Meals', products: kfcMeals)],
    ),
    Shop(
      id: 'adidas',
      name: 'Adidas',
      kindLabel: '(Clothes)',
      tags: 'Fitnes, sport, pigiamas',
      kind: ShopKind.clothes,
      logo: AppAssets.adidasLogoImage,
      distanceKm: 3.1,
      rateLabel: 'Good',
      sections: const [],
    ),
    Shop(
      id: 'apple',
      name: 'Apple',
      kindLabel: '(mobile)',
      tags: 'Mobile, Ipad',
      kind: ShopKind.mobile,
      logo: AppAssets.appleLogoImage,
      cover: AppAssets.macbookProM1Image,
      distanceKm: 3.1,
      minutes: 30,
      sections: [ShopSection(name: 'Laptops', products: appleProducts)],
    ),
    Shop(
      id: 'itech',
      name: 'Itech',
      kindLabel: '(mobile)',
      tags: 'Laptop, Moniters..',
      kind: ShopKind.mobile,
      logo: AppAssets.itechLogoImage,
      cover: AppAssets.macbookPro13Image,
      sections: [ShopSection(name: 'Laptops', products: appleProducts)],
    ),
    Shop(
      id: 'organic',
      name: 'Organic',
      kindLabel: '(Groceries)',
      tags: 'Fish, Rice, Wheat..',
      kind: ShopKind.groceries,
      logo: AppAssets.organicLogoImage,
      cover: AppAssets.organicCoverImage,
      featured: true,
      tabs: const ['Bakery', 'Meat', 'Pasta', 'Dairy', 'Frozen Foods', 'Seafood', 'Condiments'],
      sections: [
        ShopSection(name: 'Bakery', products: bakery),
        ShopSection(name: 'Meat', products: meat),
      ],
    ),
    Shop(
      id: 'mella',
      name: 'Mella',
      kindLabel: '(Groceries)',
      tags: 'Fruits, Milk..',
      kind: ShopKind.groceries,
      logo: AppAssets.mellaLogoImage,
      cover: AppAssets.frozenFoodsImage,
      sections: [ShopSection(name: 'Bakery', products: bakery)],
    ),
    Shop(
      id: 'fresh',
      name: 'Fresh',
      kindLabel: '(Groceries)',
      tags: 'Carrots, bread..',
      kind: ShopKind.groceries,
      logo: AppAssets.freshLogoImage,
      cover: AppAssets.bakeryBreadsImage,
      sections: [ShopSection(name: 'Bakery', products: bakery)],
    ),
  ];

  static const List<SubCategory> foodSubs = [
    SubCategory(id: 'chinese', name: 'Chineses', image: AppAssets.subChineseImage),
    SubCategory(id: 'grill', name: 'Grill', image: AppAssets.subGrillImage),
    SubCategory(id: 'sandwich', name: 'Sandwishs', image: AppAssets.subSandwichImage),
  ];

  static const List<SubCategory> grocerySubs = [
    SubCategory(id: 'bakery', name: 'Backery', image: AppAssets.bakeryBreadsImage),
    SubCategory(id: 'meat', name: 'Meat', image: AppAssets.meatSteaksImage),
    SubCategory(id: 'pasta', name: 'Pasta', image: AppAssets.pastaImage),
    SubCategory(id: 'seafood', name: 'Seafood', image: AppAssets.lobsterImage),
    SubCategory(id: 'condiments', name: 'Condiments', image: AppAssets.ketchupImage),
    SubCategory(id: 'cereals', name: 'Cereals', image: AppAssets.cerealImage),
    SubCategory(id: 'frozen', name: 'Frozen', image: AppAssets.frozenFoodsImage),
  ];

  static const List<String> recentSearches = ['Table', 'food', 'mobile', 'Tomato', 'Ketchup'];

  static final List<Order> orders = [
    for (final (i, s) in OrderState.values.indexed)
      Order(id: 'o$i', number: '5426974', shopId: 'kfc', state: s, day: 10, month: 'OCT', total: 20.41, items: kfcMeals),
  ];

  static const List<Address> addresses = [
    Address(id: 'a1', label: 'Albuquerque', line: '1766 Reel Avenue'),
    Address(id: 'a2', label: 'Southfield', line: '1767 Tennessee Avenue'),
    Address(id: 'a3', label: 'My home', line: 'Norcross, 1252 Layman Court'),
  ];

  static final List<WalletTransaction> transactions = [
    WalletTransaction(id: '123456', amount: 8.04, time: '12:40pm-22 OCT', shopName: 'Done.burger&more', items: kfcMeals),
    WalletTransaction(id: '123457', amount: 8.04, time: '12:40pm-22 OCT', shopName: 'Done.burger&more', items: kfcMeals),
    WalletTransaction(id: '123458', amount: 12.7, time: '09:15am-21 OCT', shopName: 'Chinese', items: chineseDrinks.take(2).toList(), isWithdraw: false),
  ];

  /// Every product in the catalog.
  static List<Product> get allProducts => {
    for (final p in [for (final s in shops) ...s.products, ...wishDrinks, ...fruits]) p.id: p,
  }.values.toList();
}
