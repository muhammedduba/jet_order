import 'package:get_it/get_it.dart';
import 'package:jet_order/app/config/storage/app_storage.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/bloc/locale/locale_cubit.dart';
import 'package:jet_order/app/core/bloc/wishlist/wishlist_cubit.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// The service locator.
final GetIt getIt = GetIt.instance;

/// Registers every dependency. Call once from `main`.
Future<void> configureDependencies() async {
  if (getIt.isRegistered<AppStorage>()) return;
  getIt
    ..registerSingleton<AppStorage>(await AppStorage.create())
    ..registerLazySingleton<CatalogRepository>(CatalogRepository.new)
    ..registerLazySingleton<CartCubit>(CartCubit.new)
    ..registerLazySingleton<WishlistCubit>(WishlistCubit.new)
    ..registerLazySingleton<AddressBookCubit>(AddressBookCubit.new)
    ..registerLazySingleton<LocaleCubit>(() => LocaleCubit(getIt<AppStorage>()));
}
