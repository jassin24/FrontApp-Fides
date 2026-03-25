import 'dart:convert';

ResponseStatus responseStatusFromJson(String str) => ResponseStatus.fromJson(json.decode(str));

String responseStatusToJson(ResponseStatus data) => json.encode(data.toJson());

class ResponseStatus {
  final String status;
  final String message;

  ResponseStatus({
    required this.status,
    required this.message,
  });

  factory ResponseStatus.fromJson(Map<String, dynamic> json) => ResponseStatus(
        status: json["status"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
      };
}
