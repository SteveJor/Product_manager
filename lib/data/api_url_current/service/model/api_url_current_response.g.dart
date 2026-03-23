// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_url_current_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiUrlCurrentResponse _$ApiUrlCurrentResponseFromJson(
  Map<String, dynamic> json,
) => ApiUrlCurrentResponse(
  message: json['message'] as String?,
  status: (json['status'] as num?)?.toInt(),
  response: json['response'] == null
      ? null
      : ApiUrlCurrentModel.fromJson(json['response'] as Map<String, dynamic>),
  type: json['type'] as String?,
);

Map<String, dynamic> _$ApiUrlCurrentResponseToJson(
  ApiUrlCurrentResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'response': instance.response,
  'message': instance.message,
  'type': instance.type,
};

ApiUrlCurrentModel _$ApiUrlCurrentModelFromJson(Map<String, dynamic> json) =>
    ApiUrlCurrentModel(
      project: json['project'] as String,
      server: json['server'] as String,
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$ApiUrlCurrentModelToJson(ApiUrlCurrentModel instance) =>
    <String, dynamic>{
      'project': instance.project,
      'server': instance.server,
      'version': instance.version,
    };
