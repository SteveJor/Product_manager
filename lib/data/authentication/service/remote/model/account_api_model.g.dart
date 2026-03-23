// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountApiResponse _$AccountApiResponseFromJson(Map<String, dynamic> json) =>
    AccountApiResponse(
      status: json['status'] as bool?,
      data: json['data'] == null
          ? null
          : AccountApiModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountApiResponseToJson(AccountApiResponse instance) =>
    <String, dynamic>{'status': instance.status, 'data': instance.data};

AccountApiModel _$AccountApiModelFromJson(Map<String, dynamic> json) =>
    AccountApiModel(guid: (json['guid'] as num?)?.toInt());

Map<String, dynamic> _$AccountApiModelToJson(AccountApiModel instance) =>
    <String, dynamic>{'guid': instance.guid};
