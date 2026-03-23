import 'package:equatable/equatable.dart';

class Account extends Equatable {
  final int? id;
  final int? guid;

  const Account({this.id, this.guid});

  @override
  String toString() {
    return 'Account{id: $id,guid: $guid }';
  }

  @override
  List<Object?> get props => [id, guid];
}
