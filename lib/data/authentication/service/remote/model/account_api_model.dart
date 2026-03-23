import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../model/Account.dart';

part 'account_api_model.g.dart';

@JsonSerializable()
class AccountApiResponse {
  final bool? status;
  final AccountApiModel? data;

  AccountApiResponse({this.status, this.data});

  @override
  String toString() {
    return 'AccountApiResponse{status: $status, response: $data}';
  }

  Map<String, dynamic> toJson() => _$AccountApiResponseToJson(this);

  factory AccountApiResponse.fromJson(Map<String, dynamic> json) =>
      _$AccountApiResponseFromJson(json);
}

@JsonSerializable()
class AccountApiModel {
  final int? guid;

  AccountApiModel({this.guid});

  @override
  String toString() {
    return 'AccountApiModel{guid: $guid }';
  }

  Map<String, dynamic> toJson() => _$AccountApiModelToJson(this);

  factory AccountApiModel.fromJson(Map<String, dynamic> json) =>
      _$AccountApiModelFromJson(json);

  Account toAccount() {
    return Account(guid: guid);
  }
}
