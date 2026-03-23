// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthApiResponse _$AuthApiResponseFromJson(Map<String, dynamic> json) =>
    AuthApiResponse(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : AuthApiModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthApiResponseToJson(AuthApiResponse instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

AuthApiModel _$AuthApiModelFromJson(Map<String, dynamic> json) => AuthApiModel(
  message: json['message'] as String?,
  account: json['account'] == null
      ? null
      : AccountApiModel.fromJson(json['account'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AuthApiModelToJson(AuthApiModel instance) =>
    <String, dynamic>{'message': instance.message, 'account': instance.account};

AuthErrorApiResponse _$AuthErrorApiResponseFromJson(
  Map<String, dynamic> json,
) => AuthErrorApiResponse(
  success: json['success'] as bool?,
  error: json['error'] == null
      ? null
      : ErrorApiModel.fromJson(json['error'] as Map<String, dynamic>),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$AuthErrorApiResponseToJson(
  AuthErrorApiResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'error': instance.error,
  'timestamp': instance.timestamp?.toIso8601String(),
};

ErrorApiModel _$ErrorApiModelFromJson(Map<String, dynamic> json) =>
    ErrorApiModel(
      code: json['code'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ErrorApiModelToJson(ErrorApiModel instance) =>
    <String, dynamic>{'code': instance.code, 'message': instance.message};

ReloadApiResponse _$ReloadApiResponseFromJson(Map<String, dynamic> json) =>
    ReloadApiResponse(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : DataReload.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReloadApiResponseToJson(ReloadApiResponse instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

DataReload _$DataReloadFromJson(Map<String, dynamic> json) => DataReload(
  message: json['message'] as String?,
  company: json['company'] as String?,
);

Map<String, dynamic> _$DataReloadToJson(DataReload instance) =>
    <String, dynamic>{'message': instance.message, 'company': instance.company};
