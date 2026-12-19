///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsAr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ar common = _Translations$common$ar._(_root);
	@override late final _Translations$nav$ar nav = _Translations$nav$ar._(_root);
	@override late final _Translations$auth$ar auth = _Translations$auth$ar._(_root);
	@override late final _Translations$home$ar home = _Translations$home$ar._(_root);
	@override late final _Translations$category$ar category = _Translations$category$ar._(_root);
	@override late final _Translations$shop$ar shop = _Translations$shop$ar._(_root);
	@override late final _Translations$product$ar product = _Translations$product$ar._(_root);
	@override late final _Translations$cart$ar cart = _Translations$cart$ar._(_root);
	@override late final _Translations$placeOrder$ar placeOrder = _Translations$placeOrder$ar._(_root);
	@override late final _Translations$search$ar search = _Translations$search$ar._(_root);
	@override late final _Translations$wishlist$ar wishlist = _Translations$wishlist$ar._(_root);
	@override late final _Translations$profile$ar profile = _Translations$profile$ar._(_root);
	@override late final _Translations$settings$ar settings = _Translations$settings$ar._(_root);
	@override late final _Translations$orders$ar orders = _Translations$orders$ar._(_root);
	@override late final _Translations$wallet$ar wallet = _Translations$wallet$ar._(_root);
	@override late final _Translations$stores$ar stores = _Translations$stores$ar._(_root);
	@override late final _Translations$address$ar address = _Translations$address$ar._(_root);
}

// Path: common
class _Translations$common$ar extends Translations$common$en {
	_Translations$common$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get skip => 'تخطي';
	@override String get seeAll => 'عرض الكل';
	@override String get apply => 'تطبيق';
	@override String get add => 'إضافة';
	@override String get jod => 'د.أ';
	@override String items({required Object count}) => '${count} منتجات';
	@override String off({required Object percent}) => 'خصم ${percent}%';
	@override String get retry => 'حاول مرة أخرى';
	@override String get emptyTitle => 'لا يوجد شيء هنا بعد';
	@override String get emptyBody => 'عندما تضيف شيئاً سيظهر هنا.';
	@override String get failureTitle => 'حدث خطأ ما';
	@override String get failureBody => 'اسحب للأسفل أو اضغط بالأسفل للمحاولة مجدداً.';
	@override String get yourNotes => 'اكتب ملاحظاتك هنا...';
	@override String get searchHint => 'عن ماذا تبحث؟';
	@override String get useCurrentLocation => 'استخدم موقعي الحالي';
	@override String version({required Object v}) => 'الإصدار ${v}';
}

// Path: nav
class _Translations$nav$ar extends Translations$nav$en {
	_Translations$nav$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get home => 'الرئيسية';
	@override String get search => 'البحث';
	@override String get wishlist => 'المفضلة';
	@override String get profile => 'حسابي';
}

// Path: auth
class _Translations$auth$ar extends Translations$auth$en {
	_Translations$auth$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get loginTitle => 'تسجيل الدخول';
	@override String get loginWelcome => 'أهلاً بعودتك، نتمنى لك تجربة رائعة';
	@override String get emailOrPhone => 'البريد أو رقم الهاتف';
	@override String get emailHint => 'Jetorder@gmail.com';
	@override String get password => 'كلمة المرور';
	@override String get passwordHint => 'كلمة المرور الخاصة بك';
	@override String get forgotPassword => 'نسيت كلمة المرور؟';
	@override String get noAccount => 'ليس لديك حساب؟';
	@override String get signUp => 'إنشاء حساب';
	@override String get haveAccount => 'لديك حساب بالفعل؟';
	@override String get signUpTitle => 'إنشاء حساب';
	@override String get signUpWelcomeStart => 'أهلاً بك في تطبيق ';
	@override String get signUpWelcomeBrand => 'جت أوردر';
	@override String get signUpWelcomeEnd => '، نتمنى لك أفضل تجربة';
	@override String get firstName => 'الاسم الأول*';
	@override String get firstNameHint => 'أحمد';
	@override String get lastName => 'اسم العائلة*';
	@override String get lastNameHint => 'عابدة';
	@override String get emailRequired => 'البريد الإلكتروني*';
	@override String get passwordRequired => 'كلمة المرور*';
	@override String get confirmPassword => 'تأكيد كلمة المرور*';
	@override String get confirmPasswordHint => 'أعد كتابة كلمة المرور';
	@override String get phoneTitle => 'رقم الهاتف';
	@override String get phoneWelcomeStart => 'أهلاً بك في ';
	@override String get phoneWelcomeBrand => 'جت أوردر';
	@override String get phoneWelcomeEnd => '، نتمنى لك تجربة رائعة';
	@override String get phoneLabel => 'رقم الهاتف';
	@override String get phoneHint => '987 654 321';
	@override String get continueLabel => 'متابعة';
	@override String get verifyTitle => 'تأكيد الرقم';
	@override String get verifyBody => 'سنرسل رمز التحقق إلى رقم هاتفك، شكراً لصبرك';
	@override String get yourPhoneIs => 'رقم هاتفك هو:';
	@override String get resendIn => 'إعادة الإرسال خلال: ';
	@override String get resend => 'إعادة الإرسال';
	@override String get wrongNumber => 'هذا ليس رقمي';
	@override String get fillAll => 'يرجى تعبئة كل الحقول';
	@override String get passwordsMismatch => 'كلمتا المرور غير متطابقتين';
	@override String get wrongCode => 'الرمز غير صحيح، حاول مجدداً';
}

// Path: home
class _Translations$home$ar extends Translations$home$en {
	_Translations$home$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String hi({required Object name}) => 'أهلاً ${name}';
	@override String get getWhatYouWant => 'اطلب ما تريد';
	@override String get whatYouWant => 'ماذا تريد؟';
	@override String get popularNear => 'أشهر الأماكن القريبة منك';
	@override String get food => 'طعام';
	@override String get foodSub => 'وجبات شرقية، وجبات غربية\nسندويشات، مشاوي';
	@override String get groceries => 'بقالة';
	@override String get groceriesSub => 'طماطم، خيار... وغيرها';
	@override String get mobile => 'جوالات';
	@override String get mobileSub => 'جوالات، لابتوبات...';
	@override String get clothes => 'ملابس';
	@override String get clothesSub => 'قمصان، بناطيل، جاكيتات..';
	@override String get flowers => 'ورود';
	@override String get perfumes => 'عطور';
	@override String get toys => 'ألعاب';
}

// Path: category
class _Translations$category$ar extends Translations$category$en {
	_Translations$category$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String findPlace({required Object name}) => 'أماكن ${name} القريبة منك';
}

// Path: shop
class _Translations$shop$ar extends Translations$shop$en {
	_Translations$shop$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get follow => 'متابعة';
	@override String get following => 'تتابعه';
	@override String minimumOrder({required Object value}) => 'أقل طلب ${value}';
	@override String get points => 'لديك 200 نقطة (0.90 د.أ)';
	@override String get freeDeliveryStart => 'توصيل مجاني';
	@override String get freeDeliveryEnd => ' إذا طلبت بأكثر من 10 د.أ';
	@override String get discountStart => 'احصل على ';
	@override String get discountEnd => 'خصم 20%';
	@override String itemsInCart({required Object count}) => '${count} منتج في السلة';
	@override String get viewCart => 'عرض السلة';
}

// Path: product
class _Translations$product$ar extends Translations$product$en {
	_Translations$product$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get variation => 'الحجم';
	@override String get addition => 'الإضافات';
	@override String get var1 => 'اختر 1';
	@override String get add1 => 'أضف 1';
	@override String get specialInstructions => 'تعليمات خاصة';
	@override String get addToCart => 'أضف إلى السلة';
	@override String get added => 'أضيف إلى السلة';
}

// Path: cart
class _Translations$cart$ar extends Translations$cart$en {
	_Translations$cart$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'السلة';
	@override String get orderFrom => 'الطلب من ';
	@override String get clearCart => 'إفراغ السلة';
	@override String additions({required Object count}) => '${count} إضافات';
	@override String get addNote => 'أضف ملاحظة';
	@override String get summary => 'الملخص';
	@override String get subtotal => 'المجموع الفرعي';
	@override String get deliveryFee => 'رسوم التوصيل';
	@override String get serviceFee => 'رسوم الخدمة';
	@override String get discount => 'الخصم';
	@override String get total => 'المبلغ الإجمالي';
	@override String get discountCode => 'كود الخصم';
	@override String get discountHint => 'أضف كود الخصم';
	@override String checkout({required Object total}) => 'الدفع ${total}';
	@override String get emptyTitle => 'سلتك فارغة';
	@override String get emptyBody => 'أضف شيئاً لذيذاً وسيصل إلى هنا.';
}

// Path: placeOrder
class _Translations$placeOrder$ar extends Translations$placeOrder$en {
	_Translations$placeOrder$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إتمام الطلب';
	@override String get subtitle => 'يرجى اختيار تفضيلاتك';
	@override String get selectAddress => 'اختر العنوان';
	@override String get paymentMethod => 'طريقة الدفع';
	@override String get cash => 'الدفع عند الاستلام';
	@override String get visa => 'بطاقة فيزا';
	@override String get zain => 'زين كاش';
	@override String get wallet => 'محفظتي';
	@override String placeOrder({required Object total}) => 'تأكيد الطلب ${total}';
	@override String get placed => 'طلبك في الطريق!';
	@override String get placedBody => 'سنوصله لك بأسرع ما يمكن.';
	@override String get backHome => 'العودة للرئيسية';
}

// Path: search
class _Translations$search$ar extends Translations$search$en {
	_Translations$search$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'البحث';
	@override String get recent => 'عمليات البحث الأخيرة';
	@override String resultsStart({required Object count}) => '${count} نتيجة لـ ';
	@override String get products => 'المنتجات';
	@override String get stores => 'المتاجر';
	@override String get filterBy => 'فرز حسب';
	@override String get byCategory => 'الفرز حسب الفئة';
	@override String get byClosest => 'الفرز حسب الأقرب';
	@override String get farAway => 'بعيد ';
	@override String get meter => 'متر';
	@override String get byPrice => 'الفرز حسب السعر';
	@override String get startFrom => 'يبدأ من';
	@override String get to => 'إلى';
	@override String get applyFilter => 'تطبيق الفرز';
}

// Path: wishlist
class _Translations$wishlist$ar extends Translations$wishlist$en {
	_Translations$wishlist$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'المفضلة';
}

// Path: profile
class _Translations$profile$ar extends Translations$profile$en {
	_Translations$profile$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'حسابي';
	@override String get statistics => 'الإحصائيات';
	@override String get myOrders => 'طلباتي';
	@override String get wallet => 'المحفظة';
	@override String get management => 'إدارة الحساب';
	@override String get stores => 'المتاجر التي تتابعها';
	@override String get addresses => 'عناويني';
	@override String get application => 'التطبيق';
	@override String get settings => 'الإعدادات';
	@override String get help => 'المساعدة والدعم';
	@override String get about => 'عن التطبيق';
	@override String get logout => 'تسجيل الخروج';
}

// Path: settings
class _Translations$settings$ar extends Translations$settings$en {
	_Translations$settings$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الإعدادات';
	@override String get subtitle => 'عدّل إعداداتك لتكون سعيداً :)';
	@override String get language => 'اللغة';
	@override String get country => 'الدولة';
	@override String get notification => 'الإشعارات';
	@override String get english => 'English';
	@override String get arabic => 'العربية';
}

// Path: orders
class _Translations$orders$ar extends Translations$orders$en {
	_Translations$orders$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'طلباتي';
	@override String get subtitleStart => 'كل الطلبات التي ';
	@override String get subtitleBrand => 'جت';
	@override String get subtitleEnd => ' وصلتك';
	@override String get orderNo => 'رقم الطلب: ';
	@override String get placeName => 'اسم المكان: ';
	@override String get orderState => 'حالة الطلب: ';
	@override String get active => 'نشط';
	@override String get delivered => 'تم التوصيل';
	@override String get pending => 'قيد الانتظار';
	@override String get canceled => 'ملغي';
	@override String get refunded => 'مسترد';
	@override String get detailsTitle => 'تفاصيل الطلب';
	@override String get orderNoShort => 'رقم الطلب:';
	@override String get orderItems => 'منتجات الطلب';
}

// Path: wallet
class _Translations$wallet$ar extends Translations$wallet$en {
	_Translations$wallet$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'المحفظة';
	@override String get subtitle => 'أضف رصيداً لمحفظتك لتشتري ما تحب';
	@override String get balance => 'رصيدك الحالي';
	@override String get deposited => 'إيداع';
	@override String get withdraw => 'سحب';
	@override String get statistics => 'الإحصائيات';
	@override String get today => 'اليوم';
	@override String get transactions => 'جدول المعاملات';
	@override String withdrawAt({required Object time}) => 'سحب في ${time}';
	@override String id({required Object id}) => 'المعرف: ${id}';
	@override String itemsFromStart({required Object count}) => '${count} منتجات من ';
	@override String get transactionTitle => 'تفاصيل المعاملة';
}

// Path: stores
class _Translations$stores$ar extends Translations$stores$en {
	_Translations$stores$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'المتاجر التي تتابعها';
	@override String get subtitle => 'المتاجر التي تحبها';
}

// Path: address
class _Translations$address$ar extends Translations$address$en {
	_Translations$address$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'عناويني';
	@override String get subtitle => 'احفظ عناوينك';
	@override String get addNew => 'إضافة عنوان جديد';
	@override String get address => 'العنوان';
	@override String get addressHint => 'عنوانك';
	@override String get city => 'المدينة';
	@override String get cityHint => 'مدينتك';
	@override String get area => 'المنطقة';
	@override String get areaHint => 'شارعك';
	@override String get label => 'اسم العنوان';
	@override String get labelHint => 'مثلاً: البيت';
	@override String get selectAddress => 'اختر العنوان';
	@override String get selectCountry => 'اختر الدولة';
	@override String get choiceAddress => 'اختيار العنوان';
	@override String get setManual => 'تحديد يدوي';
	@override String get setLocation => 'حدد هذا الموقع';
	@override String get jordan => 'الأردن';
	@override String get uae => 'الإمارات';
	@override String get bahrain => 'البحرين';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.skip' => 'تخطي',
			'common.seeAll' => 'عرض الكل',
			'common.apply' => 'تطبيق',
			'common.add' => 'إضافة',
			'common.jod' => 'د.أ',
			'common.items' => ({required Object count}) => '${count} منتجات',
			'common.off' => ({required Object percent}) => 'خصم ${percent}%',
			'common.retry' => 'حاول مرة أخرى',
			'common.emptyTitle' => 'لا يوجد شيء هنا بعد',
			'common.emptyBody' => 'عندما تضيف شيئاً سيظهر هنا.',
			'common.failureTitle' => 'حدث خطأ ما',
			'common.failureBody' => 'اسحب للأسفل أو اضغط بالأسفل للمحاولة مجدداً.',
			'common.yourNotes' => 'اكتب ملاحظاتك هنا...',
			'common.searchHint' => 'عن ماذا تبحث؟',
			'common.useCurrentLocation' => 'استخدم موقعي الحالي',
			'common.version' => ({required Object v}) => 'الإصدار ${v}',
			'nav.home' => 'الرئيسية',
			'nav.search' => 'البحث',
			'nav.wishlist' => 'المفضلة',
			'nav.profile' => 'حسابي',
			'auth.loginTitle' => 'تسجيل الدخول',
			'auth.loginWelcome' => 'أهلاً بعودتك، نتمنى لك تجربة رائعة',
			'auth.emailOrPhone' => 'البريد أو رقم الهاتف',
			'auth.emailHint' => 'Jetorder@gmail.com',
			'auth.password' => 'كلمة المرور',
			'auth.passwordHint' => 'كلمة المرور الخاصة بك',
			'auth.forgotPassword' => 'نسيت كلمة المرور؟',
			'auth.noAccount' => 'ليس لديك حساب؟',
			'auth.signUp' => 'إنشاء حساب',
			'auth.haveAccount' => 'لديك حساب بالفعل؟',
			'auth.signUpTitle' => 'إنشاء حساب',
			'auth.signUpWelcomeStart' => 'أهلاً بك في تطبيق ',
			'auth.signUpWelcomeBrand' => 'جت أوردر',
			'auth.signUpWelcomeEnd' => '، نتمنى لك أفضل تجربة',
			'auth.firstName' => 'الاسم الأول*',
			'auth.firstNameHint' => 'أحمد',
			'auth.lastName' => 'اسم العائلة*',
			'auth.lastNameHint' => 'عابدة',
			'auth.emailRequired' => 'البريد الإلكتروني*',
			'auth.passwordRequired' => 'كلمة المرور*',
			'auth.confirmPassword' => 'تأكيد كلمة المرور*',
			'auth.confirmPasswordHint' => 'أعد كتابة كلمة المرور',
			'auth.phoneTitle' => 'رقم الهاتف',
			'auth.phoneWelcomeStart' => 'أهلاً بك في ',
			'auth.phoneWelcomeBrand' => 'جت أوردر',
			'auth.phoneWelcomeEnd' => '، نتمنى لك تجربة رائعة',
			'auth.phoneLabel' => 'رقم الهاتف',
			'auth.phoneHint' => '987 654 321',
			'auth.continueLabel' => 'متابعة',
			'auth.verifyTitle' => 'تأكيد الرقم',
			'auth.verifyBody' => 'سنرسل رمز التحقق إلى رقم هاتفك، شكراً لصبرك',
			'auth.yourPhoneIs' => 'رقم هاتفك هو:',
			'auth.resendIn' => 'إعادة الإرسال خلال: ',
			'auth.resend' => 'إعادة الإرسال',
			'auth.wrongNumber' => 'هذا ليس رقمي',
			'auth.fillAll' => 'يرجى تعبئة كل الحقول',
			'auth.passwordsMismatch' => 'كلمتا المرور غير متطابقتين',
			'auth.wrongCode' => 'الرمز غير صحيح، حاول مجدداً',
			'home.hi' => ({required Object name}) => 'أهلاً ${name}',
			'home.getWhatYouWant' => 'اطلب ما تريد',
			'home.whatYouWant' => 'ماذا تريد؟',
			'home.popularNear' => 'أشهر الأماكن القريبة منك',
			'home.food' => 'طعام',
			'home.foodSub' => 'وجبات شرقية، وجبات غربية\nسندويشات، مشاوي',
			'home.groceries' => 'بقالة',
			'home.groceriesSub' => 'طماطم، خيار... وغيرها',
			'home.mobile' => 'جوالات',
			'home.mobileSub' => 'جوالات، لابتوبات...',
			'home.clothes' => 'ملابس',
			'home.clothesSub' => 'قمصان، بناطيل، جاكيتات..',
			'home.flowers' => 'ورود',
			'home.perfumes' => 'عطور',
			'home.toys' => 'ألعاب',
			'category.findPlace' => ({required Object name}) => 'أماكن ${name} القريبة منك',
			'shop.follow' => 'متابعة',
			'shop.following' => 'تتابعه',
			'shop.minimumOrder' => ({required Object value}) => 'أقل طلب ${value}',
			'shop.points' => 'لديك 200 نقطة (0.90 د.أ)',
			'shop.freeDeliveryStart' => 'توصيل مجاني',
			'shop.freeDeliveryEnd' => ' إذا طلبت بأكثر من 10 د.أ',
			'shop.discountStart' => 'احصل على ',
			'shop.discountEnd' => 'خصم 20%',
			'shop.itemsInCart' => ({required Object count}) => '${count} منتج في السلة',
			'shop.viewCart' => 'عرض السلة',
			'product.variation' => 'الحجم',
			'product.addition' => 'الإضافات',
			'product.var1' => 'اختر 1',
			'product.add1' => 'أضف 1',
			'product.specialInstructions' => 'تعليمات خاصة',
			'product.addToCart' => 'أضف إلى السلة',
			'product.added' => 'أضيف إلى السلة',
			'cart.title' => 'السلة',
			'cart.orderFrom' => 'الطلب من ',
			'cart.clearCart' => 'إفراغ السلة',
			'cart.additions' => ({required Object count}) => '${count} إضافات',
			'cart.addNote' => 'أضف ملاحظة',
			'cart.summary' => 'الملخص',
			'cart.subtotal' => 'المجموع الفرعي',
			'cart.deliveryFee' => 'رسوم التوصيل',
			'cart.serviceFee' => 'رسوم الخدمة',
			'cart.discount' => 'الخصم',
			'cart.total' => 'المبلغ الإجمالي',
			'cart.discountCode' => 'كود الخصم',
			'cart.discountHint' => 'أضف كود الخصم',
			'cart.checkout' => ({required Object total}) => 'الدفع ${total}',
			'cart.emptyTitle' => 'سلتك فارغة',
			'cart.emptyBody' => 'أضف شيئاً لذيذاً وسيصل إلى هنا.',
			'placeOrder.title' => 'إتمام الطلب',
			'placeOrder.subtitle' => 'يرجى اختيار تفضيلاتك',
			'placeOrder.selectAddress' => 'اختر العنوان',
			'placeOrder.paymentMethod' => 'طريقة الدفع',
			'placeOrder.cash' => 'الدفع عند الاستلام',
			'placeOrder.visa' => 'بطاقة فيزا',
			'placeOrder.zain' => 'زين كاش',
			'placeOrder.wallet' => 'محفظتي',
			'placeOrder.placeOrder' => ({required Object total}) => 'تأكيد الطلب ${total}',
			'placeOrder.placed' => 'طلبك في الطريق!',
			'placeOrder.placedBody' => 'سنوصله لك بأسرع ما يمكن.',
			'placeOrder.backHome' => 'العودة للرئيسية',
			'search.title' => 'البحث',
			'search.recent' => 'عمليات البحث الأخيرة',
			'search.resultsStart' => ({required Object count}) => '${count} نتيجة لـ ',
			'search.products' => 'المنتجات',
			'search.stores' => 'المتاجر',
			'search.filterBy' => 'فرز حسب',
			'search.byCategory' => 'الفرز حسب الفئة',
			'search.byClosest' => 'الفرز حسب الأقرب',
			'search.farAway' => 'بعيد ',
			'search.meter' => 'متر',
			'search.byPrice' => 'الفرز حسب السعر',
			'search.startFrom' => 'يبدأ من',
			'search.to' => 'إلى',
			'search.applyFilter' => 'تطبيق الفرز',
			'wishlist.title' => 'المفضلة',
			'profile.title' => 'حسابي',
			'profile.statistics' => 'الإحصائيات',
			'profile.myOrders' => 'طلباتي',
			'profile.wallet' => 'المحفظة',
			'profile.management' => 'إدارة الحساب',
			'profile.stores' => 'المتاجر التي تتابعها',
			'profile.addresses' => 'عناويني',
			'profile.application' => 'التطبيق',
			'profile.settings' => 'الإعدادات',
			'profile.help' => 'المساعدة والدعم',
			'profile.about' => 'عن التطبيق',
			'profile.logout' => 'تسجيل الخروج',
			'settings.title' => 'الإعدادات',
			'settings.subtitle' => 'عدّل إعداداتك لتكون سعيداً :)',
			'settings.language' => 'اللغة',
			'settings.country' => 'الدولة',
			'settings.notification' => 'الإشعارات',
			'settings.english' => 'English',
			'settings.arabic' => 'العربية',
			'orders.title' => 'طلباتي',
			'orders.subtitleStart' => 'كل الطلبات التي ',
			'orders.subtitleBrand' => 'جت',
			'orders.subtitleEnd' => ' وصلتك',
			'orders.orderNo' => 'رقم الطلب: ',
			'orders.placeName' => 'اسم المكان: ',
			'orders.orderState' => 'حالة الطلب: ',
			'orders.active' => 'نشط',
			'orders.delivered' => 'تم التوصيل',
			'orders.pending' => 'قيد الانتظار',
			'orders.canceled' => 'ملغي',
			'orders.refunded' => 'مسترد',
			'orders.detailsTitle' => 'تفاصيل الطلب',
			'orders.orderNoShort' => 'رقم الطلب:',
			'orders.orderItems' => 'منتجات الطلب',
			'wallet.title' => 'المحفظة',
			'wallet.subtitle' => 'أضف رصيداً لمحفظتك لتشتري ما تحب',
			'wallet.balance' => 'رصيدك الحالي',
			'wallet.deposited' => 'إيداع',
			'wallet.withdraw' => 'سحب',
			'wallet.statistics' => 'الإحصائيات',
			'wallet.today' => 'اليوم',
			'wallet.transactions' => 'جدول المعاملات',
			'wallet.withdrawAt' => ({required Object time}) => 'سحب في ${time}',
			'wallet.id' => ({required Object id}) => 'المعرف: ${id}',
			'wallet.itemsFromStart' => ({required Object count}) => '${count} منتجات من ',
			'wallet.transactionTitle' => 'تفاصيل المعاملة',
			'stores.title' => 'المتاجر التي تتابعها',
			'stores.subtitle' => 'المتاجر التي تحبها',
			'address.title' => 'عناويني',
			'address.subtitle' => 'احفظ عناوينك',
			'address.addNew' => 'إضافة عنوان جديد',
			'address.address' => 'العنوان',
			'address.addressHint' => 'عنوانك',
			'address.city' => 'المدينة',
			'address.cityHint' => 'مدينتك',
			'address.area' => 'المنطقة',
			'address.areaHint' => 'شارعك',
			'address.label' => 'اسم العنوان',
			'address.labelHint' => 'مثلاً: البيت',
			'address.selectAddress' => 'اختر العنوان',
			'address.selectCountry' => 'اختر الدولة',
			'address.choiceAddress' => 'اختيار العنوان',
			'address.setManual' => 'تحديد يدوي',
			'address.setLocation' => 'حدد هذا الموقع',
			'address.jordan' => 'الأردن',
			'address.uae' => 'الإمارات',
			'address.bahrain' => 'البحرين',
			_ => null,
		};
	}
}
