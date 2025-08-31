import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import '../user/user_model.dart' show UserModel;

part 'register_response_model.g.dart';

@JsonSerializable()
class RegisterResponseModel extends Equatable {
  final bool success;
  final String message;
  final RegisterData data;

  const RegisterResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterResponseModelToJson(this);

  @override
  List<Object?> get props => [success, message, data];
}

@JsonSerializable()
class RegisterData extends Equatable {
  final UserModel user;

  @JsonKey(name: 'access_token')
  final String accessToken;

  @JsonKey(name: 'token_type')
  final String tokenType;

  const RegisterData({
    required this.user,
    required this.accessToken,
    required this.tokenType,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) =>
      _$RegisterDataFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterDataToJson(this);

  @override
  List<Object?> get props => [user, accessToken, tokenType];
}
