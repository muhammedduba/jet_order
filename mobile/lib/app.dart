import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/themes/app_theme.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/bloc/locale/locale_cubit.dart';
import 'package:jet_order/app/core/bloc/wishlist/wishlist_cubit.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/routes/app_pages.dart';
import 'package:material_ui/material_ui.dart';

/// The JetOrder app.
class JetOrderApp extends StatelessWidget {
  /// Creates the app.
  const JetOrderApp({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider.value(value: getIt<CartCubit>()),
      BlocProvider.value(value: getIt<WishlistCubit>()),
      BlocProvider.value(value: getIt<AddressBookCubit>()),
      BlocProvider.value(value: getIt<LocaleCubit>()),
    ],
    child: ScreenUtilInit(
      designSize: const Size(AppDimensions.designWidth, AppDimensions.designHeight),
      minTextAdapt: true,
      builder: (context, _) => BlocBuilder<LocaleCubit, AppLocale>(
        builder: (context, locale) => TranslationProvider(
          child: MaterialApp.router(
            title: 'JetOrder',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            routerConfig: AppPages.router,
            locale: locale.flutterLocale,
            supportedLocales: AppLocaleUtils.supportedLocales,
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
          ),
        ),
      ),
    ),
  );
}
