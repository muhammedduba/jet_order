import 'package:equatable/equatable.dart';

/// A saved delivery address.
class Address extends Equatable {
  const Address({required this.id, required this.label, required this.line});

  final String id;
  final String label;
  final String line;

  /// Returns a copy with new values.
  Address copyWith({String? label, String? line}) => Address(id: id, label: label ?? this.label, line: line ?? this.line);

  @override
  List<Object?> get props => [id, label, line];
}
