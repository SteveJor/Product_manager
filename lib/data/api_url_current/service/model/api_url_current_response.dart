import 'package:freezed_annotation/freezed_annotation.dart';

import '../../model/api_url_current.dart';

part 'api_url_current_response.g.dart';

@JsonSerializable()
class ApiUrlCurrentResponse {
  final int? status;
  final ApiUrlCurrentModel? response;
  final String? message;
  final String? type;

  const ApiUrlCurrentResponse({
    this.message,
    this.status,
    this.response,
    this.type,
  });

  factory ApiUrlCurrentResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiUrlCurrentResponseFromJson(json);

  @override
  String toString() {
    return 'ApiUrlCurrentResponse{status: $status, response: $response, message: $message, type: $type}';
  }
}

@JsonSerializable()
class ApiUrlCurrentModel {
  final String project;
  final String server;
  final int version;

  const ApiUrlCurrentModel({
    required this.project,
    required this.server,
    required this.version,
  });

  factory ApiUrlCurrentModel.fromJson(Map<String, dynamic> json) =>
      _$ApiUrlCurrentModelFromJson(json);

  ApiUrlCurrent toApiUrlCurrent() {
    return ApiUrlCurrent(project: project, version: version, server: server);
  }

  @override
  String toString() {
    return 'ApiUrlCurrentModel{project: $project, server: $server, version: $version}';
  }
}
