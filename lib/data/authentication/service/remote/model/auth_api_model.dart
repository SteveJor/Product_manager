import 'package:freezed_annotation/freezed_annotation.dart';

import 'account_api_model.dart';

part 'auth_api_model.g.dart';

@JsonSerializable()
class AuthApiResponse {
  final bool? success;
  final AuthApiModel? data;

  AuthApiResponse({this.success, this.data});

  @override
  String toString() {
    return 'AuthApiResponse{success: $success, data: $data}';
  }

  Map<String, dynamic> toJson() => _$AuthApiResponseToJson(this);

  factory AuthApiResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthApiResponseFromJson(json);
}

@JsonSerializable()
class AuthApiModel {
  final String? message;
  final AccountApiModel? account;

  AuthApiModel({this.message, this.account});

  @override
  String toString() {
    return 'AuthApiModel{message: $message, account: $account}';
  }

  Map<String, dynamic> toJson() => _$AuthApiModelToJson(this);

  factory AuthApiModel.fromJson(Map<String, dynamic> json) =>
      _$AuthApiModelFromJson(json);
}

@JsonSerializable()
class AuthErrorApiResponse {
  final bool? success;
  final ErrorApiModel? error;
  final DateTime? timestamp;

  AuthErrorApiResponse({this.success, this.error, this.timestamp});

  @override
  String toString() {
    return 'AuthErrorApiResponse{success: $success, error: $error, timestamp: $timestamp}';
  }

  Map<String, dynamic> toJson() => _$AuthErrorApiResponseToJson(this);

  factory AuthErrorApiResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthErrorApiResponseFromJson(json);
}

@JsonSerializable()
class ErrorApiModel {
  final String? code;
  final String? message;

  ErrorApiModel({this.code, this.message});

  Map<String, dynamic> toJson() => _$ErrorApiModelToJson(this);

  factory ErrorApiModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorApiModelFromJson(json);

  @override
  String toString() {
    return 'ErrorApiModel{code: $code, message: $message}';
  }
}

@JsonSerializable()
class ReloadApiResponse {
  final bool? success;
  final DataReload? data;

  ReloadApiResponse({this.success, this.data});

  Map<String, dynamic> toJson() => _$ReloadApiResponseToJson(this);

  factory ReloadApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ReloadApiResponseFromJson(json);

  @override
  String toString() {
    return 'ReloadApiResponse{success: $success}';
  }
}

@JsonSerializable()
class DataReload {
  final String? message;
  final String? company;

  DataReload({this.message, this.company});

  Map<String, dynamic> toJson() => _$DataReloadToJson(this);

  factory DataReload.fromJson(Map<String, dynamic> json) =>
      _$DataReloadFromJson(json);

  @override
  String toString() {
    return 'DataReload{message: $message, company: $company}';
  }
}
