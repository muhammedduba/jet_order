// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

/// Asset paths and font families. Use these instead of string literals.
abstract final class AppAssets {
  /// Heading font (Figma: Symbio AR+LT, replaced by the free Cairo).
  static const String headingFontFamily = 'Cairo';

  /// Body font (Figma: DIN Next LT W23, replaced by the free Tajawal).
  static const String bodyFontFamily = 'Tajawal';

  static const String _icons = 'assets/icons';
  static const String _vectors = 'assets/vectors';

  /// Figma `wishlist_stroke_icon`.
  static const String wishlistStrokeIcon = '$_icons/wishlist_stroke.svg';

  /// Figma `wishlist_fill_icon`.
  static const String wishlistFillIcon = '$_icons/wishlist_fill.svg';

  /// Figma `Home_stroke_icon`.
  static const String homeStrokeIcon = '$_icons/home_stroke.svg';

  /// Figma `Home_fill_icon`.
  static const String homeFillIcon = '$_icons/home_fill.svg';

  /// Figma `search_stroke_icon`.
  static const String searchStrokeIcon = '$_icons/search_stroke.svg';

  /// Figma `search_fill_icon`.
  static const String searchFillIcon = '$_icons/search_fill.svg';

  /// Figma `profile_stroke_icon`.
  static const String profileStrokeIcon = '$_icons/profile_stroke.svg';

  /// Figma `profile_fill_icon`.
  static const String profileFillIcon = '$_icons/profile_fill.svg';

  /// Figma `share_icon`.
  static const String shareIcon = '$_icons/share.svg';

  /// Figma `delivery _rating_icon`.
  static const String deliveryRatingIcon = '$_icons/delivery_rating.svg';

  /// Figma `delivery_time_icon`.
  static const String deliveryTimeIcon = '$_icons/delivery_time.svg';

  /// Figma `delivary_cost_icon`.
  static const String deliveryCostIcon = '$_icons/delivery_cost.svg';

  /// Figma `add_to_cart_icon`.
  static const String addToCartIcon = '$_icons/add_to_cart.svg';

  /// Figma `cart_order-added_icon`.
  static const String cartOrderAddedIcon = '$_icons/cart_order_added.svg';

  /// Figma `cart_icon`.
  static const String cartIcon = '$_icons/cart.svg';

  /// Figma `cart_off_icon`.
  static const String cartOffIcon = '$_icons/cart_off.svg';

  /// Figma `rate_icon`.
  static const String rateIcon = '$_icons/rate.svg';

  /// Figma `location-icon`.
  static const String locationIcon = '$_icons/location.svg';

  /// Figma `languages_icon`.
  static const String languagesIcon = '$_icons/languages.svg';

  /// Figma `country_icon`.
  static const String countryIcon = '$_icons/country.svg';

  /// Figma `edit_icon`.
  static const String editIcon = '$_icons/edit.svg';

  /// Figma `delete_icon`.
  static const String deleteIcon = '$_icons/delete.svg';

  /// Figma `order_icon`.
  static const String orderIcon = '$_icons/order.svg';

  /// Figma `date_icon`.
  static const String dateIcon = '$_icons/date.svg';

  /// Figma `current_loaction_icon`.
  static const String currentLocationIcon = '$_icons/current_location.svg';

  /// Figma `logout_icon`.
  static const String logoutIcon = '$_icons/logout.svg';

  /// Figma `jordan_flag_icon`.
  static const String jordanFlagIcon = '$_icons/jordan_flag.svg';

  /// Figma `UAE_flag_icon`.
  static const String uaeFlagIcon = '$_icons/uae_flag.svg';

  /// Figma `Bahrain_flag_icon`.
  static const String bahrainFlagIcon = '$_icons/bahrain_flag.svg';

  /// Figma `distance-icon`.
  static const String distanceIcon = '$_icons/distance.svg';

  /// Figma `clock_icon`.
  static const String clockIcon = '$_icons/clock.svg';

  /// Figma `close_icon`.
  static const String closeIcon = '$_icons/close.svg';

  /// Figma `order_icon`.
  static const String order2Icon = '$_icons/order_2.svg';

  /// Figma `settings_icon`.
  static const String settingsIcon = '$_icons/settings.svg';

  /// Figma `wallet_icon`.
  static const String walletIcon = '$_icons/wallet.svg';

  /// Figma `stores_icon`.
  static const String storesIcon = '$_icons/stores.svg';

  /// Figma `address_icon`.
  static const String addressIcon = '$_icons/address.svg';

  /// Figma `help_icon`.
  static const String helpIcon = '$_icons/help.svg';

  /// Figma `about_icon`.
  static const String aboutIcon = '$_icons/about.svg';

  /// Figma `notification_off_icon`.
  static const String notificationOffIcon = '$_icons/notification_off.svg';

  /// Figma `notification_on_icon`.
  static const String notificationOnIcon = '$_icons/notification_on.svg';

  /// Figma `pin_icon`.
  static const String pinIcon = '$_icons/pin.svg';

  /// Figma `list_icon`.
  static const String listIcon = '$_icons/list.svg';

  /// Figma `grid_iocn`.
  static const String gridIcon = '$_icons/grid.svg';

  /// Figma `eys-icon`.
  static const String eyeIcon = '$_icons/eye.svg';

  /// Figma `arrow-icon`.
  static const String arrowIcon = '$_icons/arrow.svg';

  /// Figma `light_icon`.
  static const String lightIcon = '$_icons/light.svg';

  /// Figma `dark_icon`.
  static const String darkIcon = '$_icons/dark.svg';

  /// Figma `arrowback-icon`.
  static const String arrowBackIcon = '$_icons/arrow_back.svg';

  /// Figma `closee_icon`.
  static const String closeAltIcon = '$_icons/close_alt.svg';

  /// Figma `mines_icon`.
  static const String minusIcon = '$_icons/minus.svg';

  /// Figma `plus_icon`.
  static const String plusIcon = '$_icons/plus.svg';

  /// Figma `check_icon`.
  static const String checkIcon = '$_icons/check.svg';

  /// Figma `menu_icon`.
  static const String menuIcon = '$_icons/menu.svg';

  /// Figma `filter_icon`.
  static const String filterIcon = '$_icons/filter.svg';

  /// Figma `right_arrow_icon`.
  static const String rightArrowIcon = '$_icons/right_arrow.svg';

  /// Figma `cash_icon`.
  static const String cashIcon = '$_icons/cash.svg';

  /// Figma `deposited_icon`.
  static const String depositedIcon = '$_icons/deposited.svg';

  /// Figma `withdraw_icon`.
  static const String withdrawIcon = '$_icons/withdraw.svg';

  /// Figma `visa_icon`.
  static const String visaIcon = '$_icons/visa.svg';

  /// Figma `zaincach_icon`.
  static const String zainCashIcon = '$_icons/zain_cash.svg';

  /// Figma `Info-icon__Property 1=Default`.
  static const String infoIcon = '$_icons/info.svg';

  /// Figma `perfume_vector`.
  static const String perfumeVector = '$_vectors/perfume.svg';

  /// Figma `Toys-vector`.
  static const String toysVector = '$_vectors/toys.svg';

  /// Figma `Groceries_vector`.
  static const String groceriesVector = '$_vectors/groceries.svg';

  /// Figma `Flowers_vector`.
  static const String flowersVector = '$_vectors/flowers.svg';

  /// Figma `mobile_vector`.
  static const String mobileVector = '$_vectors/mobile.svg';

  /// Figma `Food_vector`.
  static const String foodVector = '$_vectors/food.svg';

  /// Figma `Cloth_vector`.
  static const String clothVector = '$_vectors/cloth.svg';

  /// Figma `Logo`.
  static const String logo = '$_vectors/logo.svg';

  /// Figma `location_marker_vector`.
  static const String locationMarkerVector = '$_vectors/location_marker.svg';

  /// Every icon, for previews and tests.
  static const List<String> icons = [
    wishlistStrokeIcon,
    wishlistFillIcon,
    homeStrokeIcon,
    homeFillIcon,
    searchStrokeIcon,
    searchFillIcon,
    profileStrokeIcon,
    profileFillIcon,
    shareIcon,
    deliveryRatingIcon,
    deliveryTimeIcon,
    deliveryCostIcon,
    addToCartIcon,
    cartOrderAddedIcon,
    cartIcon,
    cartOffIcon,
    rateIcon,
    locationIcon,
    languagesIcon,
    countryIcon,
    editIcon,
    deleteIcon,
    orderIcon,
    dateIcon,
    currentLocationIcon,
    logoutIcon,
    jordanFlagIcon,
    uaeFlagIcon,
    bahrainFlagIcon,
    distanceIcon,
    clockIcon,
    closeIcon,
    order2Icon,
    settingsIcon,
    walletIcon,
    storesIcon,
    addressIcon,
    helpIcon,
    aboutIcon,
    notificationOffIcon,
    notificationOnIcon,
    pinIcon,
    listIcon,
    gridIcon,
    eyeIcon,
    arrowIcon,
    lightIcon,
    darkIcon,
    arrowBackIcon,
    closeAltIcon,
    minusIcon,
    plusIcon,
    checkIcon,
    menuIcon,
    filterIcon,
    rightArrowIcon,
    cashIcon,
    depositedIcon,
    withdrawIcon,
    visaIcon,
    zainCashIcon,
    infoIcon,
  ];

  /// Every vector illustration, for previews and tests.
  static const List<String> vectors = [
    perfumeVector,
    toysVector,
    groceriesVector,
    flowersVector,
    mobileVector,
    foodVector,
    clothVector,
    logo,
    locationMarkerVector,
  ];

  static const String _images = 'assets/images';

  /// Vector `wordmark.svg`.
  static const String wordmarkVector = '$_vectors/wordmark.svg';

  /// Vector `pattern.svg`.
  static const String patternVector = '$_vectors/pattern.svg';

  /// Vector `ads.svg`.
  static const String adsVector = '$_vectors/ads.svg';

  /// Vector `ticket.svg`.
  static const String ticketVector = '$_vectors/ticket.svg';

  /// Image `adidas_logo.jpg`.
  static const String adidasLogoImage = '$_images/adidas_logo.jpg';

  /// Image `apple_logo.jpg`.
  static const String appleLogoImage = '$_images/apple_logo.jpg';

  /// Image `babka.jpg`.
  static const String babkaImage = '$_images/babka.jpg';

  /// Image `bakery_breads.jpg`.
  static const String bakeryBreadsImage = '$_images/bakery_breads.jpg';

  /// Image `blueberries.jpg`.
  static const String blueberriesImage = '$_images/blueberries.jpg';

  /// Image `bread_brown.jpg`.
  static const String breadBrownImage = '$_images/bread_brown.jpg';

  /// Image `bread_loaf.jpg`.
  static const String breadLoafImage = '$_images/bread_loaf.jpg';

  /// Image `bubble_tea.jpg`.
  static const String bubbleTeaImage = '$_images/bubble_tea.jpg';

  /// Image `burger_logo.jpg`.
  static const String burgerLogoImage = '$_images/burger_logo.jpg';

  /// Image `cereal.jpg`.
  static const String cerealImage = '$_images/cereal.jpg';

  /// Image `cheese_chechil.jpg`.
  static const String cheeseChechilImage = '$_images/cheese_chechil.jpg';

  /// Image `cheese_motal.jpg`.
  static const String cheeseMotalImage = '$_images/cheese_motal.jpg';

  /// Image `chinese_cover.jpg`.
  static const String chineseCoverImage = '$_images/chinese_cover.jpg';

  /// Image `chinese_logo.jpg`.
  static const String chineseLogoImage = '$_images/chinese_logo.jpg';

  /// Image `chrysanthemum_tea.jpg`.
  static const String chrysanthemumTeaImage = '$_images/chrysanthemum_tea.jpg';

  /// Image `coconut_milk.jpg`.
  static const String coconutMilkImage = '$_images/coconut_milk.jpg';

  /// Image `croissants.jpg`.
  static const String croissantsImage = '$_images/croissants.jpg';

  /// Image `donuts.jpg`.
  static const String donutsImage = '$_images/donuts.jpg';

  /// Image `drink_jiuniang.jpg`.
  static const String drinkJiuniangImage = '$_images/drink_jiuniang.jpg';

  /// Image `drink_jiuniang_rice.jpg`.
  static const String drinkJiuniangRiceImage = '$_images/drink_jiuniang_rice.jpg';

  /// Image `drink_melon_float.jpg`.
  static const String drinkMelonFloatImage = '$_images/drink_melon_float.jpg';

  /// Image `drink_melon_float_2.jpg`.
  static const String drinkMelonFloat2Image = '$_images/drink_melon_float_2.jpg';

  /// Image `drink_strawberry_limeade.jpg`.
  static const String drinkStrawberryLimeadeImage = '$_images/drink_strawberry_limeade.jpg';

  /// Image `fresh_logo.jpg`.
  static const String freshLogoImage = '$_images/fresh_logo.jpg';

  /// Image `frozen_chicken.jpg`.
  static const String frozenChickenImage = '$_images/frozen_chicken.jpg';

  /// Image `frozen_foods.jpg`.
  static const String frozenFoodsImage = '$_images/frozen_foods.jpg';

  /// Image `itech_logo.jpg`.
  static const String itechLogoImage = '$_images/itech_logo.jpg';

  /// Image `ketchup.jpg`.
  static const String ketchupImage = '$_images/ketchup.jpg';

  /// Image `kfc_logo.jpg`.
  static const String kfcLogoImage = '$_images/kfc_logo.jpg';

  /// Image `kfc_meal_1.jpg`.
  static const String kfcMeal1Image = '$_images/kfc_meal_1.jpg';

  /// Image `kfc_meal_2.jpg`.
  static const String kfcMeal2Image = '$_images/kfc_meal_2.jpg';

  /// Image `kfc_meal_3.jpg`.
  static const String kfcMeal3Image = '$_images/kfc_meal_3.jpg';

  /// Image `kfc_meal_4.jpg`.
  static const String kfcMeal4Image = '$_images/kfc_meal_4.jpg';

  /// Image `lobster.jpg`.
  static const String lobsterImage = '$_images/lobster.jpg';

  /// Image `macbook_pro_13.jpg`.
  static const String macbookPro13Image = '$_images/macbook_pro_13.jpg';

  /// Image `macbook_pro_m1.jpg`.
  static const String macbookProM1Image = '$_images/macbook_pro_m1.jpg';

  /// Image `map.jpg`.
  static const String mapImage = '$_images/map.jpg';

  /// Image `meat_board.jpg`.
  static const String meatBoardImage = '$_images/meat_board.jpg';

  /// Image `meat_burger_pack.jpg`.
  static const String meatBurgerPackImage = '$_images/meat_burger_pack.jpg';

  /// Image `meat_pack.jpg`.
  static const String meatPackImage = '$_images/meat_pack.jpg';

  /// Image `meat_steaks.jpg`.
  static const String meatSteaksImage = '$_images/meat_steaks.jpg';

  /// Image `mella_logo.jpg`.
  static const String mellaLogoImage = '$_images/mella_logo.jpg';

  /// Image `organic_cover.jpg`.
  static const String organicCoverImage = '$_images/organic_cover.jpg';

  /// Image `organic_logo.jpg`.
  static const String organicLogoImage = '$_images/organic_logo.jpg';

  /// Image `pasta.jpg`.
  static const String pastaImage = '$_images/pasta.jpg';

  /// Image `pearl_milk_tea.jpg`.
  static const String pearlMilkTeaImage = '$_images/pearl_milk_tea.jpg';

  /// Image `placeholder.jpg`.
  static const String placeholderImage = '$_images/placeholder.jpg';

  /// Image `soybean_milk.jpg`.
  static const String soybeanMilkImage = '$_images/soybean_milk.jpg';

  /// Image `strawberries.jpg`.
  static const String strawberriesImage = '$_images/strawberries.jpg';

  /// Image `street_food_logo.jpg`.
  static const String streetFoodLogoImage = '$_images/street_food_logo.jpg';

  /// Image `sub_chinese.jpg`.
  static const String subChineseImage = '$_images/sub_chinese.jpg';

  /// Image `sub_grill.jpg`.
  static const String subGrillImage = '$_images/sub_grill.jpg';

  /// Image `sub_sandwich.jpg`.
  static const String subSandwichImage = '$_images/sub_sandwich.jpg';
}
