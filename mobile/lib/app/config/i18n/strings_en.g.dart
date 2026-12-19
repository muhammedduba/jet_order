///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$nav$en nav = Translations$nav$en.internal(_root);
	late final Translations$auth$en auth = Translations$auth$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$category$en category = Translations$category$en.internal(_root);
	late final Translations$shop$en shop = Translations$shop$en.internal(_root);
	late final Translations$product$en product = Translations$product$en.internal(_root);
	late final Translations$cart$en cart = Translations$cart$en.internal(_root);
	late final Translations$placeOrder$en placeOrder = Translations$placeOrder$en.internal(_root);
	late final Translations$search$en search = Translations$search$en.internal(_root);
	late final Translations$wishlist$en wishlist = Translations$wishlist$en.internal(_root);
	late final Translations$profile$en profile = Translations$profile$en.internal(_root);
	late final Translations$settings$en settings = Translations$settings$en.internal(_root);
	late final Translations$orders$en orders = Translations$orders$en.internal(_root);
	late final Translations$wallet$en wallet = Translations$wallet$en.internal(_root);
	late final Translations$stores$en stores = Translations$stores$en.internal(_root);
	late final Translations$address$en address = Translations$address$en.internal(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'See all'
	String get seeAll => 'See all';

	/// en: 'Apply'
	String get apply => 'Apply';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'JOD'
	String get jod => 'JOD';

	/// en: 'x$count items'
	String items({required Object count}) => 'x${count} items';

	/// en: '$percent%off'
	String off({required Object percent}) => '${percent}%off';

	/// en: 'Try again'
	String get retry => 'Try again';

	/// en: 'Nothing here yet'
	String get emptyTitle => 'Nothing here yet';

	/// en: 'When you add something it shows up here.'
	String get emptyBody => 'When you add something it shows up here.';

	/// en: 'Something went wrong'
	String get failureTitle => 'Something went wrong';

	/// en: 'Pull down or tap below to try again.'
	String get failureBody => 'Pull down or tap below to try again.';

	/// en: 'Your notes here...'
	String get yourNotes => 'Your notes here...';

	/// en: 'What are you looking for?'
	String get searchHint => 'What are you looking for?';

	/// en: 'Use my current location'
	String get useCurrentLocation => 'Use my current location';

	/// en: 'Version $v'
	String version({required Object v}) => 'Version ${v}';
}

// Path: nav
class Translations$nav$en {
	Translations$nav$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Wishlist'
	String get wishlist => 'Wishlist';

	/// en: 'Profile'
	String get profile => 'Profile';
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log in'
	String get loginTitle => 'Log in';

	/// en: 'Welcome again, Hope you have a nice experience'
	String get loginWelcome => 'Welcome again, Hope you have a nice experience';

	/// en: 'Email or your phone'
	String get emailOrPhone => 'Email or your phone';

	/// en: 'Jetorder@gmail.com'
	String get emailHint => 'Jetorder@gmail.com';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Your password'
	String get passwordHint => 'Your password';

	/// en: 'Forgot password?'
	String get forgotPassword => 'Forgot password?';

	/// en: 'Don’t have an account?'
	String get noAccount => 'Don’t have an account?';

	/// en: 'Sign up'
	String get signUp => 'Sign up';

	/// en: 'Already have an account?'
	String get haveAccount => 'Already have an account?';

	/// en: 'Sign up'
	String get signUpTitle => 'Sign up';

	/// en: 'Welcome at '
	String get signUpWelcomeStart => 'Welcome at ';

	/// en: 'Jetorder'
	String get signUpWelcomeBrand => 'Jetorder';

	/// en: ' app, wish you best experience'
	String get signUpWelcomeEnd => ' app, wish you best experience';

	/// en: 'First Name*'
	String get firstName => 'First Name*';

	/// en: 'Ahmad'
	String get firstNameHint => 'Ahmad';

	/// en: 'Last Name*'
	String get lastName => 'Last Name*';

	/// en: 'Abeda'
	String get lastNameHint => 'Abeda';

	/// en: 'Email*'
	String get emailRequired => 'Email*';

	/// en: 'Password*'
	String get passwordRequired => 'Password*';

	/// en: 'Confirm Password*'
	String get confirmPassword => 'Confirm Password*';

	/// en: 'Confirm your password'
	String get confirmPasswordHint => 'Confirm your password';

	/// en: 'Phone Number'
	String get phoneTitle => 'Phone Number';

	/// en: 'Welcome at '
	String get phoneWelcomeStart => 'Welcome at ';

	/// en: 'JET-ORDER'
	String get phoneWelcomeBrand => 'JET-ORDER';

	/// en: ', Hope you have a nice experience'
	String get phoneWelcomeEnd => ', Hope you have a nice experience';

	/// en: 'Phone Number'
	String get phoneLabel => 'Phone Number';

	/// en: '987 654 321'
	String get phoneHint => '987 654 321';

	/// en: 'Continue'
	String get continueLabel => 'Continue';

	/// en: 'Number verifecation'
	String get verifyTitle => 'Number verifecation';

	/// en: 'Will send OTP code to your moile number, plase be patient with us'
	String get verifyBody => 'Will send OTP code to your moile number, plase be patient with us';

	/// en: 'Your mobile phone is:'
	String get yourPhoneIs => 'Your mobile phone is:';

	/// en: 'Resend code in: '
	String get resendIn => 'Resend code in: ';

	/// en: 'Resend'
	String get resend => 'Resend';

	/// en: 'That doesn’t my number'
	String get wrongNumber => 'That doesn’t my number';

	/// en: 'Please fill all the fields'
	String get fillAll => 'Please fill all the fields';

	/// en: 'Passwords do not match'
	String get passwordsMismatch => 'Passwords do not match';

	/// en: 'Wrong code, try again'
	String get wrongCode => 'Wrong code, try again';
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hi $name'
	String hi({required Object name}) => 'Hi ${name}';

	/// en: 'Get what you want'
	String get getWhatYouWant => 'Get what you want';

	/// en: 'What you want?'
	String get whatYouWant => 'What you want?';

	/// en: 'Find popular place near you'
	String get popularNear => 'Find popular place near you';

	/// en: 'Food'
	String get food => 'Food';

	/// en: 'Oriental meals, Western meals Sandwichs, Grills'
	String get foodSub => 'Oriental meals, Western meals\nSandwichs, Grills';

	/// en: 'Groceries'
	String get groceries => 'Groceries';

	/// en: 'Tomatoes, Cucumbers..etc'
	String get groceriesSub => 'Tomatoes, Cucumbers..etc';

	/// en: 'Mobile'
	String get mobile => 'Mobile';

	/// en: 'Mobile, labtob..ets'
	String get mobileSub => 'Mobile, labtob..ets';

	/// en: 'Clothes'
	String get clothes => 'Clothes';

	/// en: 'T-shirt, pants, jacket..'
	String get clothesSub => 'T-shirt, pants, jacket..';

	/// en: 'Flowers'
	String get flowers => 'Flowers';

	/// en: 'Perfumes'
	String get perfumes => 'Perfumes';

	/// en: 'Toys'
	String get toys => 'Toys';
}

// Path: category
class Translations$category$en {
	Translations$category$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Find $name place near you'
	String findPlace({required Object name}) => 'Find ${name} place near you';
}

// Path: shop
class Translations$shop$en {
	Translations$shop$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Follow'
	String get follow => 'Follow';

	/// en: 'Following'
	String get following => 'Following';

	/// en: 'Minimum order $value'
	String minimumOrder({required Object value}) => 'Minimum order ${value}';

	/// en: 'You have 200 points (0.90JOD)'
	String get points => 'You have 200 points (0.90JOD)';

	/// en: 'Free'
	String get freeDeliveryStart => 'Free';

	/// en: ' Delivery if you order +10 JOD'
	String get freeDeliveryEnd => ' Delivery if you order +10 JOD';

	/// en: 'Get '
	String get discountStart => 'Get ';

	/// en: '20% OFF'
	String get discountEnd => '20% OFF';

	/// en: '$count item in cart'
	String itemsInCart({required Object count}) => '${count} item in cart';

	/// en: 'View cart'
	String get viewCart => 'View cart';
}

// Path: product
class Translations$product$en {
	Translations$product$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Variation'
	String get variation => 'Variation';

	/// en: 'Addition'
	String get addition => 'Addition';

	/// en: 'Var 1'
	String get var1 => 'Var 1';

	/// en: 'Add 1'
	String get add1 => 'Add 1';

	/// en: 'Special instructions'
	String get specialInstructions => 'Special instructions';

	/// en: 'Add To Cart'
	String get addToCart => 'Add To Cart';

	/// en: 'Added to cart'
	String get added => 'Added to cart';
}

// Path: cart
class Translations$cart$en {
	Translations$cart$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cart'
	String get title => 'Cart';

	/// en: 'Order From '
	String get orderFrom => 'Order From ';

	/// en: 'Clear cart'
	String get clearCart => 'Clear cart';

	/// en: '$count Addition'
	String additions({required Object count}) => '${count} Addition';

	/// en: 'Add a note'
	String get addNote => 'Add a note';

	/// en: 'Summary'
	String get summary => 'Summary';

	/// en: 'Subtotal'
	String get subtotal => 'Subtotal';

	/// en: 'Delivery fee'
	String get deliveryFee => 'Delivery fee';

	/// en: 'Service fee'
	String get serviceFee => 'Service fee';

	/// en: 'Discount'
	String get discount => 'Discount';

	/// en: 'Total amount'
	String get total => 'Total amount';

	/// en: 'Discount code'
	String get discountCode => 'Discount code';

	/// en: 'Add dicaount code'
	String get discountHint => 'Add dicaount code';

	/// en: 'Checkout $total'
	String checkout({required Object total}) => 'Checkout ${total}';

	/// en: 'Your cart is empty'
	String get emptyTitle => 'Your cart is empty';

	/// en: 'Add something tasty and it lands here.'
	String get emptyBody => 'Add something tasty and it lands here.';
}

// Path: placeOrder
class Translations$placeOrder$en {
	Translations$placeOrder$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Complete order'
	String get title => 'Complete order';

	/// en: 'Please select your preferences'
	String get subtitle => 'Please select your preferences';

	/// en: 'Select address'
	String get selectAddress => 'Select address';

	/// en: 'payment method'
	String get paymentMethod => 'payment method';

	/// en: 'Cash on delivery'
	String get cash => 'Cash on delivery';

	/// en: 'Visa card'
	String get visa => 'Visa card';

	/// en: 'Zain Cash'
	String get zain => 'Zain Cash';

	/// en: 'My Wallet'
	String get wallet => 'My Wallet';

	/// en: 'Place Order $total'
	String placeOrder({required Object total}) => 'Place Order ${total}';

	/// en: 'Your order is on its way!'
	String get placed => 'Your order is on its way!';

	/// en: 'We jet it to you as fast as we can.'
	String get placedBody => 'We jet it to you as fast as we can.';

	/// en: 'Back to home'
	String get backHome => 'Back to home';
}

// Path: search
class Translations$search$en {
	Translations$search$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search'
	String get title => 'Search';

	/// en: 'Recent searches'
	String get recent => 'Recent searches';

	/// en: '$count results for '
	String resultsStart({required Object count}) => '${count} results for ';

	/// en: 'Products'
	String get products => 'Products';

	/// en: 'Stores'
	String get stores => 'Stores';

	/// en: 'Filter by'
	String get filterBy => 'Filter by';

	/// en: 'Filter by Category'
	String get byCategory => 'Filter by Category';

	/// en: 'Filter by closest'
	String get byClosest => 'Filter by closest';

	/// en: 'Far away '
	String get farAway => 'Far away ';

	/// en: 'Meter'
	String get meter => 'Meter';

	/// en: 'Filter by price'
	String get byPrice => 'Filter by price';

	/// en: 'Start from'
	String get startFrom => 'Start from';

	/// en: 'To'
	String get to => 'To';

	/// en: 'Apply filter'
	String get applyFilter => 'Apply filter';
}

// Path: wishlist
class Translations$wishlist$en {
	Translations$wishlist$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Wishlist'
	String get title => 'Wishlist';
}

// Path: profile
class Translations$profile$en {
	Translations$profile$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => 'Profile';

	/// en: 'Statistics'
	String get statistics => 'Statistics';

	/// en: 'My orders'
	String get myOrders => 'My orders';

	/// en: 'Wallet'
	String get wallet => 'Wallet';

	/// en: 'Management account'
	String get management => 'Management account';

	/// en: 'Stores you follow'
	String get stores => 'Stores you follow';

	/// en: 'My Addresses'
	String get addresses => 'My Addresses';

	/// en: 'Application'
	String get application => 'Application';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Help & Spport'
	String get help => 'Help & Spport';

	/// en: 'About app'
	String get about => 'About app';

	/// en: 'Log out'
	String get logout => 'Log out';
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Adjust your settings to be happy :)'
	String get subtitle => 'Adjust your settings to be happy :)';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Country'
	String get country => 'Country';

	/// en: 'Notification'
	String get notification => 'Notification';

	/// en: 'English'
	String get english => 'English';

	/// en: 'العربية'
	String get arabic => 'العربية';
}

// Path: orders
class Translations$orders$en {
	Translations$orders$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My orders'
	String get title => 'My orders';

	/// en: 'All order you '
	String get subtitleStart => 'All order you ';

	/// en: 'JET'
	String get subtitleBrand => 'JET';

	/// en: ' it'
	String get subtitleEnd => ' it';

	/// en: 'Order No: '
	String get orderNo => 'Order No: ';

	/// en: 'Place name: '
	String get placeName => 'Place name: ';

	/// en: 'Order state: '
	String get orderState => 'Order state: ';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Dlivered'
	String get delivered => 'Dlivered';

	/// en: 'Pending'
	String get pending => 'Pending';

	/// en: 'Canceled'
	String get canceled => 'Canceled';

	/// en: 'Refunded'
	String get refunded => 'Refunded';

	/// en: 'Order details'
	String get detailsTitle => 'Order details';

	/// en: 'Order No:'
	String get orderNoShort => 'Order No:';

	/// en: 'Order items'
	String get orderItems => 'Order items';
}

// Path: wallet
class Translations$wallet$en {
	Translations$wallet$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Wallet'
	String get title => 'Wallet';

	/// en: 'Add money to your wallet to buy stuff'
	String get subtitle => 'Add money to your wallet to buy stuff';

	/// en: 'Your current Balance is'
	String get balance => 'Your current  Balance is';

	/// en: 'Deposited'
	String get deposited => 'Deposited';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Statistics'
	String get statistics => 'Statistics';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Transaction table'
	String get transactions => 'Transaction table';

	/// en: 'Withdraw at $time'
	String withdrawAt({required Object time}) => 'Withdraw at ${time}';

	/// en: 'Id: $id'
	String id({required Object id}) => 'Id: ${id}';

	/// en: 'x$count items from '
	String itemsFromStart({required Object count}) => 'x${count} items from ';

	/// en: 'Transaction details'
	String get transactionTitle => 'Transaction details';
}

// Path: stores
class Translations$stores$en {
	Translations$stores$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Stores you follow'
	String get title => 'Stores you follow';

	/// en: 'Stores you love'
	String get subtitle => 'Stores you love';
}

// Path: address
class Translations$address$en {
	Translations$address$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My addresses'
	String get title => 'My addresses';

	/// en: 'Save your addresses'
	String get subtitle => 'Save your addresses';

	/// en: 'Add New Address'
	String get addNew => 'Add New Address';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'Your address'
	String get addressHint => 'Your address';

	/// en: 'City'
	String get city => 'City';

	/// en: 'Your city'
	String get cityHint => 'Your city';

	/// en: 'Area'
	String get area => 'Area';

	/// en: 'Your Streat'
	String get areaHint => 'Your Streat';

	/// en: 'Label for your address'
	String get label => 'Label for your address';

	/// en: 'Lable for address'
	String get labelHint => 'Lable for address';

	/// en: 'Select Address'
	String get selectAddress => 'Select Address';

	/// en: 'Select Country'
	String get selectCountry => 'Select Country';

	/// en: 'Choice Address'
	String get choiceAddress => 'Choice Address';

	/// en: 'Set manual'
	String get setManual => 'Set manual';

	/// en: 'Set this location'
	String get setLocation => 'Set this location';

	/// en: 'Jordan'
	String get jordan => 'Jordan';

	/// en: 'UAE'
	String get uae => 'UAE';

	/// en: 'Bahrain'
	String get bahrain => 'Bahrain';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.skip' => 'Skip',
			'common.seeAll' => 'See all',
			'common.apply' => 'Apply',
			'common.add' => 'Add',
			'common.jod' => 'JOD',
			'common.items' => ({required Object count}) => 'x${count} items',
			'common.off' => ({required Object percent}) => '${percent}%off',
			'common.retry' => 'Try again',
			'common.emptyTitle' => 'Nothing here yet',
			'common.emptyBody' => 'When you add something it shows up here.',
			'common.failureTitle' => 'Something went wrong',
			'common.failureBody' => 'Pull down or tap below to try again.',
			'common.yourNotes' => 'Your notes here...',
			'common.searchHint' => 'What are you looking for?',
			'common.useCurrentLocation' => 'Use my current location',
			'common.version' => ({required Object v}) => 'Version ${v}',
			'nav.home' => 'Home',
			'nav.search' => 'Search',
			'nav.wishlist' => 'Wishlist',
			'nav.profile' => 'Profile',
			'auth.loginTitle' => 'Log in',
			'auth.loginWelcome' => 'Welcome again, Hope you have a nice experience',
			'auth.emailOrPhone' => 'Email or your phone',
			'auth.emailHint' => 'Jetorder@gmail.com',
			'auth.password' => 'Password',
			'auth.passwordHint' => 'Your password',
			'auth.forgotPassword' => 'Forgot password?',
			'auth.noAccount' => 'Don’t have an account?',
			'auth.signUp' => 'Sign up',
			'auth.haveAccount' => 'Already have an account?',
			'auth.signUpTitle' => 'Sign up',
			'auth.signUpWelcomeStart' => 'Welcome at ',
			'auth.signUpWelcomeBrand' => 'Jetorder',
			'auth.signUpWelcomeEnd' => ' app, wish you best experience',
			'auth.firstName' => 'First Name*',
			'auth.firstNameHint' => 'Ahmad',
			'auth.lastName' => 'Last Name*',
			'auth.lastNameHint' => 'Abeda',
			'auth.emailRequired' => 'Email*',
			'auth.passwordRequired' => 'Password*',
			'auth.confirmPassword' => 'Confirm Password*',
			'auth.confirmPasswordHint' => 'Confirm your password',
			'auth.phoneTitle' => 'Phone Number',
			'auth.phoneWelcomeStart' => 'Welcome at ',
			'auth.phoneWelcomeBrand' => 'JET-ORDER',
			'auth.phoneWelcomeEnd' => ', Hope you have a nice experience',
			'auth.phoneLabel' => 'Phone Number',
			'auth.phoneHint' => '987 654 321',
			'auth.continueLabel' => 'Continue',
			'auth.verifyTitle' => 'Number verifecation',
			'auth.verifyBody' => 'Will send OTP code to your moile number, plase be patient with us',
			'auth.yourPhoneIs' => 'Your mobile phone is:',
			'auth.resendIn' => 'Resend code in: ',
			'auth.resend' => 'Resend',
			'auth.wrongNumber' => 'That doesn’t my number',
			'auth.fillAll' => 'Please fill all the fields',
			'auth.passwordsMismatch' => 'Passwords do not match',
			'auth.wrongCode' => 'Wrong code, try again',
			'home.hi' => ({required Object name}) => 'Hi ${name}',
			'home.getWhatYouWant' => 'Get what you want',
			'home.whatYouWant' => 'What you want?',
			'home.popularNear' => 'Find popular place near you',
			'home.food' => 'Food',
			'home.foodSub' => 'Oriental meals, Western meals\nSandwichs, Grills',
			'home.groceries' => 'Groceries',
			'home.groceriesSub' => 'Tomatoes, Cucumbers..etc',
			'home.mobile' => 'Mobile',
			'home.mobileSub' => 'Mobile, labtob..ets',
			'home.clothes' => 'Clothes',
			'home.clothesSub' => 'T-shirt, pants, jacket..',
			'home.flowers' => 'Flowers',
			'home.perfumes' => 'Perfumes',
			'home.toys' => 'Toys',
			'category.findPlace' => ({required Object name}) => 'Find ${name} place near you',
			'shop.follow' => 'Follow',
			'shop.following' => 'Following',
			'shop.minimumOrder' => ({required Object value}) => 'Minimum order ${value}',
			'shop.points' => 'You have 200 points (0.90JOD)',
			'shop.freeDeliveryStart' => 'Free',
			'shop.freeDeliveryEnd' => ' Delivery if you order +10 JOD',
			'shop.discountStart' => 'Get ',
			'shop.discountEnd' => '20% OFF',
			'shop.itemsInCart' => ({required Object count}) => '${count} item in cart',
			'shop.viewCart' => 'View cart',
			'product.variation' => 'Variation',
			'product.addition' => 'Addition',
			'product.var1' => 'Var 1',
			'product.add1' => 'Add 1',
			'product.specialInstructions' => 'Special instructions',
			'product.addToCart' => 'Add To Cart',
			'product.added' => 'Added to cart',
			'cart.title' => 'Cart',
			'cart.orderFrom' => 'Order From ',
			'cart.clearCart' => 'Clear cart',
			'cart.additions' => ({required Object count}) => '${count} Addition',
			'cart.addNote' => 'Add a note',
			'cart.summary' => 'Summary',
			'cart.subtotal' => 'Subtotal',
			'cart.deliveryFee' => 'Delivery fee',
			'cart.serviceFee' => 'Service fee',
			'cart.discount' => 'Discount',
			'cart.total' => 'Total amount',
			'cart.discountCode' => 'Discount code',
			'cart.discountHint' => 'Add dicaount code',
			'cart.checkout' => ({required Object total}) => 'Checkout ${total}',
			'cart.emptyTitle' => 'Your cart is empty',
			'cart.emptyBody' => 'Add something tasty and it lands here.',
			'placeOrder.title' => 'Complete order',
			'placeOrder.subtitle' => 'Please select your preferences',
			'placeOrder.selectAddress' => 'Select address',
			'placeOrder.paymentMethod' => 'payment method',
			'placeOrder.cash' => 'Cash on delivery',
			'placeOrder.visa' => 'Visa card',
			'placeOrder.zain' => 'Zain Cash',
			'placeOrder.wallet' => 'My Wallet',
			'placeOrder.placeOrder' => ({required Object total}) => 'Place Order ${total}',
			'placeOrder.placed' => 'Your order is on its way!',
			'placeOrder.placedBody' => 'We jet it to you as fast as we can.',
			'placeOrder.backHome' => 'Back to home',
			'search.title' => 'Search',
			'search.recent' => 'Recent searches',
			'search.resultsStart' => ({required Object count}) => '${count} results for ',
			'search.products' => 'Products',
			'search.stores' => 'Stores',
			'search.filterBy' => 'Filter by',
			'search.byCategory' => 'Filter by Category',
			'search.byClosest' => 'Filter by closest',
			'search.farAway' => 'Far away ',
			'search.meter' => 'Meter',
			'search.byPrice' => 'Filter by price',
			'search.startFrom' => 'Start from',
			'search.to' => 'To',
			'search.applyFilter' => 'Apply filter',
			'wishlist.title' => 'Wishlist',
			'profile.title' => 'Profile',
			'profile.statistics' => 'Statistics',
			'profile.myOrders' => 'My orders',
			'profile.wallet' => 'Wallet',
			'profile.management' => 'Management account',
			'profile.stores' => 'Stores you follow',
			'profile.addresses' => 'My Addresses',
			'profile.application' => 'Application',
			'profile.settings' => 'Settings',
			'profile.help' => 'Help & Spport',
			'profile.about' => 'About app',
			'profile.logout' => 'Log out',
			'settings.title' => 'Settings',
			'settings.subtitle' => 'Adjust your settings to be happy :)',
			'settings.language' => 'Language',
			'settings.country' => 'Country',
			'settings.notification' => 'Notification',
			'settings.english' => 'English',
			'settings.arabic' => 'العربية',
			'orders.title' => 'My orders',
			'orders.subtitleStart' => 'All order you ',
			'orders.subtitleBrand' => 'JET',
			'orders.subtitleEnd' => ' it',
			'orders.orderNo' => 'Order No: ',
			'orders.placeName' => 'Place name: ',
			'orders.orderState' => 'Order state: ',
			'orders.active' => 'Active',
			'orders.delivered' => 'Dlivered',
			'orders.pending' => 'Pending',
			'orders.canceled' => 'Canceled',
			'orders.refunded' => 'Refunded',
			'orders.detailsTitle' => 'Order details',
			'orders.orderNoShort' => 'Order No:',
			'orders.orderItems' => 'Order items',
			'wallet.title' => 'Wallet',
			'wallet.subtitle' => 'Add money to your wallet to buy stuff',
			'wallet.balance' => 'Your current  Balance is',
			'wallet.deposited' => 'Deposited',
			'wallet.withdraw' => 'Withdraw',
			'wallet.statistics' => 'Statistics',
			'wallet.today' => 'Today',
			'wallet.transactions' => 'Transaction table',
			'wallet.withdrawAt' => ({required Object time}) => 'Withdraw at ${time}',
			'wallet.id' => ({required Object id}) => 'Id: ${id}',
			'wallet.itemsFromStart' => ({required Object count}) => 'x${count} items from ',
			'wallet.transactionTitle' => 'Transaction details',
			'stores.title' => 'Stores you follow',
			'stores.subtitle' => 'Stores you love',
			'address.title' => 'My addresses',
			'address.subtitle' => 'Save your addresses',
			'address.addNew' => 'Add New Address',
			'address.address' => 'Address',
			'address.addressHint' => 'Your address',
			'address.city' => 'City',
			'address.cityHint' => 'Your city',
			'address.area' => 'Area',
			'address.areaHint' => 'Your Streat',
			'address.label' => 'Label for your address',
			'address.labelHint' => 'Lable for address',
			'address.selectAddress' => 'Select Address',
			'address.selectCountry' => 'Select Country',
			'address.choiceAddress' => 'Choice Address',
			'address.setManual' => 'Set manual',
			'address.setLocation' => 'Set this location',
			'address.jordan' => 'Jordan',
			'address.uae' => 'UAE',
			'address.bahrain' => 'Bahrain',
			_ => null,
		};
	}
}
