import 'package:equatable/equatable.dart';
import 'package:jet_order/app/core/data/models/product.dart';

/// A wallet movement (withdraw or deposit).
class WalletTransaction extends Equatable {
  const WalletTransaction({required this.id, required this.amount, required this.time, required this.shopName, required this.items, this.isWithdraw = true});

  final String id;
  final double amount;
  final String time;
  final String shopName;
  final List<Product> items;
  final bool isWithdraw;

  @override
  List<Object?> get props => [id];
}
