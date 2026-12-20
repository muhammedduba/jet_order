// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

/// Asset paths and font families. Use these instead of string literals.
abstract final class AppAssets {
  /// Heading font (Figma: Symbio AR+LT, replaced by the free Cairo).
  static const String headingFontFamily = 'Cairo';

  /// Body font (Figma: DIN Next LT W23, replaced by the free Tajawal).
  static const String bodyFontFamily = 'Tajawal';

  static const String _icons = 'assets/icons';
  static const String _vectors = 'assets/vectors';

  /// Figma `icon/Loading-B`.
  static const String loadingBIcon = '$_icons/loading_b.svg';

  /// Figma `icon/Loading-A`.
  static const String loadingAIcon = '$_icons/loading_a.svg';

  /// Figma `icon/CheckboxFalse`.
  static const String checkboxFalseIcon = '$_icons/checkbox_false.svg';

  /// Figma `icon/CheckboxTure`.
  static const String checkboxTrueIcon = '$_icons/checkbox_true.svg';

  /// Figma `icon/RadioTure`.
  static const String radioTrueIcon = '$_icons/radio_true.svg';

  /// Figma `icon/RadioFalse`.
  static const String radioFalseIcon = '$_icons/radio_false.svg';

  /// Figma `icon/SwitchPoint`.
  static const String switchPointIcon = '$_icons/switch_point.svg';

  /// Figma `icon/ToggleOn`.
  static const String toggleOnIcon = '$_icons/toggle_on.svg';

  /// Figma `icon/ToggleOff`.
  static const String toggleOffIcon = '$_icons/toggle_off.svg';

  /// Figma `icon/Item`.
  static const String itemIcon = '$_icons/item.svg';

  /// Figma `icon/ArrowLineLeft2`.
  static const String arrowLineLeft2Icon = '$_icons/arrow_line_left2.svg';

  /// Figma `icon/ArrowLineright2`.
  static const String arrowLineRight2Icon = '$_icons/arrow_line_right2.svg';

  /// Figma `icon/Home_stroke`.
  static const String homeStrokeIcon = '$_icons/home_stroke.svg';

  /// Figma `icon/delivery _rating`.
  static const String deliveryRatingIcon = '$_icons/delivery_rating.svg';

  /// Figma `icon/delivery_time`.
  static const String deliveryTimeIcon = '$_icons/delivery_time.svg';

  /// Figma `icon/delivary_cost`.
  static const String deliveryCostIcon = '$_icons/delivery_cost.svg';

  /// Figma `icon/add_to_cart`.
  static const String addToCartIcon = '$_icons/add_to_cart.svg';

  /// Figma `icon/cart_order-added`.
  static const String cartOrderAddedIcon = '$_icons/cart_order_added.svg';

  /// Figma `icon/cart`.
  static const String cartIcon = '$_icons/cart.svg';

  /// Figma `icon/cart_off`.
  static const String cartOffIcon = '$_icons/cart_off.svg';

  /// Figma `icon/location-icon`.
  static const String locationIcon = '$_icons/location.svg';

  /// Figma `icon/country`.
  static const String countryIcon = '$_icons/country.svg';

  /// Figma `icon/delete`.
  static const String deleteIcon = '$_icons/delete.svg';

  /// Figma `icon/order`.
  static const String orderIcon = '$_icons/order.svg';

  /// Figma `icon/active-order`.
  static const String activeOrderIcon = '$_icons/active_order.svg';

  /// Figma `icon/success-order`.
  static const String successOrderIcon = '$_icons/success_order.svg';

  /// Figma `icon/Failed-Orders`.
  static const String failedOrdersIcon = '$_icons/failed_orders.svg';

  /// Figma `icon/current_loaction`.
  static const String currentLocationIcon = '$_icons/current_location.svg';

  /// Figma `icon/logout`.
  static const String logoutIcon = '$_icons/logout.svg';

  /// Figma `icon/distance-icon`.
  static const String distanceIcon = '$_icons/distance.svg';

  /// Figma `icon/clock`.
  static const String clockIcon = '$_icons/clock.svg';

  /// Figma `icon/close`.
  static const String closeIcon = '$_icons/close.svg';

  /// Figma `icon/dolllar`.
  static const String dollarIcon = '$_icons/dollar.svg';

  /// Figma `icon/settings`.
  static const String settingsIcon = '$_icons/settings.svg';

  /// Figma `icon/wallet`.
  static const String walletIcon = '$_icons/wallet.svg';

  /// Figma `icon/stores`.
  static const String storesIcon = '$_icons/stores.svg';

  /// Figma `icon/address`.
  static const String addressIcon = '$_icons/address.svg';

  /// Figma `icon/about`.
  static const String aboutIcon = '$_icons/about.svg';

  /// Figma `icon/notification_on`.
  static const String notificationOnIcon = '$_icons/notification_on.svg';

  /// Figma `icon/pin`.
  static const String pinIcon = '$_icons/pin.svg';

  /// Figma `icon/eys`.
  static const String eyeIcon = '$_icons/eye.svg';

  /// Figma `icon/arrow_down`.
  static const String arrowDownIcon = '$_icons/arrow_down.svg';

  /// Figma `icon/2_arrow`.
  static const String twoArrowsIcon = '$_icons/two_arrows.svg';

  /// Figma `icon/light`.
  static const String lightIcon = '$_icons/light.svg';

  /// Figma `icon/dark`.
  static const String darkIcon = '$_icons/dark.svg';

  /// Figma `icon/arrowback-icon`.
  static const String arrowBackIcon = '$_icons/arrow_back.svg';

  /// Figma `icon/closee`.
  static const String closeAltIcon = '$_icons/close_alt.svg';

  /// Figma `icon/mines`.
  static const String minusIcon = '$_icons/minus.svg';

  /// Figma `icon/plus`.
  static const String plusIcon = '$_icons/plus.svg';

  /// Figma `icon/check`.
  static const String checkIcon = '$_icons/check.svg';

  /// Figma `icon/menu`.
  static const String menuIcon = '$_icons/menu.svg';

  /// Figma `icon/filter`.
  static const String filterIcon = '$_icons/filter.svg';

  /// Figma `icon/right_arrow`.
  static const String rightArrowIcon = '$_icons/right_arrow.svg';

  /// Figma `icon/extend`.
  static const String extendIcon = '$_icons/extend.svg';

  /// Figma `icon/drag_arrow`.
  static const String dragArrowIcon = '$_icons/drag_arrow.svg';

  /// Figma `icon/cash`.
  static const String cashIcon = '$_icons/cash.svg';

  /// Figma `icon/deposited`.
  static const String depositedIcon = '$_icons/deposited.svg';

  /// Figma `icon/withdraw`.
  static const String withdrawIcon = '$_icons/withdraw.svg';

  /// Figma `icon/visa`.
  static const String visaIcon = '$_icons/visa.svg';

  /// Figma `icon/zaincach`.
  static const String zainCashIcon = '$_icons/zain_cash.svg';

  /// Figma `icon/profile_stroke`.
  static const String profileStrokeIcon = '$_icons/profile_stroke.svg';

  /// Figma `icon/language`.
  static const String languageIcon = '$_icons/language.svg';

  /// Figma `icon/jordan_flag`.
  static const String jordanFlagIcon = '$_icons/jordan_flag.svg';

  /// Figma `icon/english-flag`.
  static const String englishFlagIcon = '$_icons/english_flag.svg';

  /// Figma `icon/USA-flag`.
  static const String usaFlagIcon = '$_icons/usa_flag.svg';

  /// Figma `icon/grid_iocn__color=dark`.
  static const String gridDarkIcon = '$_icons/grid_dark.svg';

  /// Figma `icon/grid_iocn__color=white`.
  static const String gridWhiteIcon = '$_icons/grid_white.svg';

  /// Figma `icon/list__Color=dark`.
  static const String listDarkIcon = '$_icons/list_dark.svg';

  /// Figma `icon/list__Color=white`.
  static const String listWhiteIcon = '$_icons/list_white.svg';

  /// Figma `upload_img_vector`.
  static const String uploadImgVector = '$_vectors/upload_img.svg';

  /// Figma `file_vector`.
  static const String fileVector = '$_vectors/file.svg';

  /// Figma `icon/img`.
  static const String imgIcon = '$_icons/img.svg';

  /// Figma `icon/notification_off`.
  static const String notificationOffIcon = '$_icons/notification_off.svg';

  /// Figma `icon/Percent`.
  static const String percentIcon = '$_icons/percent.svg';

  /// Figma `icon/date`.
  static const String dateIcon = '$_icons/date.svg';

  /// Figma `icon/rocket`.
  static const String rocketIcon = '$_icons/rocket.svg';

  /// Figma `icon/upload`.
  static const String uploadIcon = '$_icons/upload.svg';

  /// Figma `icon/search_stroke`.
  static const String searchStrokeIcon = '$_icons/search_stroke.svg';

  /// Figma `icon/tag`.
  static const String tagIcon = '$_icons/tag.svg';

  /// Figma `icon/heart`.
  static const String heartIcon = '$_icons/heart.svg';

  /// Figma `icon/edit`.
  static const String editIcon = '$_icons/edit.svg';

  /// Figma `icon/tags`.
  static const String tagsIcon = '$_icons/tags.svg';

  /// Figma `icon/Keyboard`.
  static const String keyboardIcon = '$_icons/keyboard.svg';

  /// Figma `icon/hotjar`.
  static const String hotjarIcon = '$_icons/hotjar.svg';

  /// Figma `icon/Deactivate`.
  static const String deactivateIcon = '$_icons/deactivate.svg';

  /// Figma `icon/clock_outline`.
  static const String clockOutlineIcon = '$_icons/clock_outline.svg';

  /// Figma `icon/Single_select`.
  static const String singleSelectIcon = '$_icons/single_select.svg';

  /// Figma `icon/clock_solid`.
  static const String clockSolidIcon = '$_icons/clock_solid.svg';

  /// Figma `icon/drag section`.
  static const String dragSectionIcon = '$_icons/drag_section.svg';

  /// Figma `icon/multi_select`.
  static const String multiSelectIcon = '$_icons/multi_select.svg';

  /// Figma `icon/help`.
  static const String helpIcon = '$_icons/help.svg';

  /// Figma `icon/star_outline`.
  static const String starOutlineIcon = '$_icons/star_outline.svg';

  /// Figma `icon/reliability`.
  static const String reliabilityIcon = '$_icons/reliability.svg';

  /// Figma `icon/star_solid`.
  static const String starSolidIcon = '$_icons/star_solid.svg';

  /// Figma `icon/trending-down`.
  static const String trendingDownIcon = '$_icons/trending_down.svg';

  /// Figma `icon/trending-up`.
  static const String trendingUpIcon = '$_icons/trending_up.svg';

  /// Figma `icon/certificate`.
  static const String certificateIcon = '$_icons/certificate.svg';

  /// Figma `icon/hourglass_outline`.
  static const String hourglassOutlineIcon = '$_icons/hourglass_outline.svg';

  /// Figma `icon/shop`.
  static const String shopIcon = '$_icons/shop.svg';

  /// Figma `icon/hourglass_outline_fill`.
  static const String hourglassOutlineFillIcon = '$_icons/hourglass_outline_fill.svg';

  /// Figma `icon/img`.
  static const String img2Icon = '$_icons/img_2.svg';

  /// Figma `icon/meteor`.
  static const String meteorIcon = '$_icons/meteor.svg';

  /// Figma `icon/product`.
  static const String productIcon = '$_icons/product.svg';

  /// Figma `icon/bookmark`.
  static const String bookmarkIcon = '$_icons/bookmark.svg';

  /// Figma `icon/gem`.
  static const String gemIcon = '$_icons/gem.svg';

  /// Figma `icon/more`.
  static const String moreIcon = '$_icons/more.svg';

  /// Figma `icon/bookmark_solid`.
  static const String bookmarkSolidIcon = '$_icons/bookmark_solid.svg';

  /// Figma `icon/mail`.
  static const String mailIcon = '$_icons/mail.svg';

  /// Figma `icon/phone`.
  static const String phoneIcon = '$_icons/phone.svg';

  /// Figma `icon/facebook`.
  static const String facebookIcon = '$_icons/facebook.svg';

  /// Figma `icon/instagram`.
  static const String instagramIcon = '$_icons/instagram.svg';

  /// Figma `icon/whatsapp`.
  static const String whatsappIcon = '$_icons/whatsapp.svg';

  /// Figma `icon/twitter`.
  static const String twitterIcon = '$_icons/twitter.svg';

  /// Figma `profile_stroke_icon`.
  static const String profileStroke2Icon = '$_icons/profile_stroke_2.svg';

  /// Figma `vector/variation`.
  static const String variationVector = '$_vectors/variation.svg';

  /// Full JetOrder logo.
  static const String fullLogoVector = '$_vectors/full_logo.svg';

  /// Logo of the top bar.
  static const String headerLogoVector = '$_vectors/header_logo.svg';

  /// Brand color stripe on top of the header.
  static const String brandBarVector = '$_vectors/brand_bar.svg';

  /// Figma `icon/reset`.
  static const String resetIcon = '$_icons/reset.svg';

  /// Figma `icon/freeze`.
  static const String freezeIcon = '$_icons/freeze.svg';

  /// Figma `icon/credit_card`.
  static const String creditCardIcon = '$_icons/credit_card.svg';

  /// Figma `Icon/bank`.
  static const String bankIcon = '$_icons/bank.svg';

  /// Figma `icon/upload_cloud`.
  static const String uploadCloudIcon = '$_icons/upload_cloud.svg';

  /// Figma `icon/check`.
  static const String check2Icon = '$_icons/check_2.svg';

  /// Figma `icon/sliders`.
  static const String slidersIcon = '$_icons/sliders.svg';

  /// Figma `icon/category`.
  static const String categoryIcon = '$_icons/category.svg';

  /// Figma `icon/ticket`.
  static const String ticketIcon = '$_icons/ticket.svg';

  /// Figma `Arrow`.
  static const String arrowIcon = '$_icons/arrow.svg';

  /// Figma `point`.
  static const String pointIcon = '$_icons/point.svg';

  /// Every icon, for previews and tests.
  static const List<String> icons = [
    loadingBIcon,
    loadingAIcon,
    checkboxFalseIcon,
    checkboxTrueIcon,
    radioTrueIcon,
    radioFalseIcon,
    switchPointIcon,
    toggleOnIcon,
    toggleOffIcon,
    itemIcon,
    arrowLineLeft2Icon,
    arrowLineRight2Icon,
    homeStrokeIcon,
    deliveryRatingIcon,
    deliveryTimeIcon,
    deliveryCostIcon,
    addToCartIcon,
    cartOrderAddedIcon,
    cartIcon,
    cartOffIcon,
    locationIcon,
    countryIcon,
    deleteIcon,
    orderIcon,
    activeOrderIcon,
    successOrderIcon,
    failedOrdersIcon,
    currentLocationIcon,
    logoutIcon,
    distanceIcon,
    clockIcon,
    closeIcon,
    dollarIcon,
    settingsIcon,
    walletIcon,
    storesIcon,
    addressIcon,
    aboutIcon,
    notificationOnIcon,
    pinIcon,
    eyeIcon,
    arrowDownIcon,
    twoArrowsIcon,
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
    extendIcon,
    dragArrowIcon,
    cashIcon,
    depositedIcon,
    withdrawIcon,
    visaIcon,
    zainCashIcon,
    profileStrokeIcon,
    languageIcon,
    jordanFlagIcon,
    englishFlagIcon,
    usaFlagIcon,
    gridDarkIcon,
    gridWhiteIcon,
    listDarkIcon,
    listWhiteIcon,
    imgIcon,
    notificationOffIcon,
    percentIcon,
    dateIcon,
    rocketIcon,
    uploadIcon,
    searchStrokeIcon,
    tagIcon,
    heartIcon,
    editIcon,
    tagsIcon,
    keyboardIcon,
    hotjarIcon,
    deactivateIcon,
    clockOutlineIcon,
    singleSelectIcon,
    clockSolidIcon,
    dragSectionIcon,
    multiSelectIcon,
    helpIcon,
    starOutlineIcon,
    reliabilityIcon,
    starSolidIcon,
    trendingDownIcon,
    trendingUpIcon,
    certificateIcon,
    hourglassOutlineIcon,
    shopIcon,
    hourglassOutlineFillIcon,
    img2Icon,
    meteorIcon,
    productIcon,
    bookmarkIcon,
    gemIcon,
    moreIcon,
    bookmarkSolidIcon,
    mailIcon,
    phoneIcon,
    facebookIcon,
    instagramIcon,
    whatsappIcon,
    twitterIcon,
    profileStroke2Icon,
    resetIcon,
    freezeIcon,
    creditCardIcon,
    bankIcon,
    uploadCloudIcon,
    check2Icon,
    slidersIcon,
    categoryIcon,
    ticketIcon,
    arrowIcon,
    pointIcon,
  ];

  /// Every vector illustration, for previews and tests.
  static const List<String> vectors = [uploadImgVector, fileVector, variationVector, fullLogoVector, headerLogoVector, brandBarVector];
}
