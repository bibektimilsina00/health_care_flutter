import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends Equatable {
  final int id;
  final String email;

  @JsonKey(name: 'full_name')
  final String fullName;

  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  final String role;

  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;

  final String? gender;

  @JsonKey(name: 'is_active')
  final bool isActive;

  @JsonKey(name: 'is_verified')
  final bool isVerified;

  @JsonKey(name: 'created_at')
  final String createdAt;

  const UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.phoneNumber,
    required this.role,
    this.dateOfBirth,
    this.gender,
    required this.isActive,
    required this.isVerified,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    email,
    fullName,
    phoneNumber,
    role,
    dateOfBirth,
    gender,
    isActive,
    isVerified,
    createdAt,
  ];
}

@JsonSerializable()
class UserProfileModel extends Equatable {
  final int id;
  final String email;

  @JsonKey(name: 'full_name')
  final String fullName;

  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  final String role;

  @JsonKey(name: 'profile_picture')
  final String? profilePicture;

  final String? bio;
  final String? location;

  // Doctor-specific fields
  final String? specialization;

  @JsonKey(name: 'medical_license')
  final String? medicalLicense;

  @JsonKey(name: 'years_of_experience')
  final int? yearsOfExperience;

  final double? rating;

  @JsonKey(name: 'consultation_fee')
  final double? consultationFee;

  @JsonKey(name: 'created_at')
  final String createdAt;

  const UserProfileModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.phoneNumber,
    required this.role,
    this.profilePicture,
    this.bio,
    this.location,
    this.specialization,
    this.medicalLicense,
    this.yearsOfExperience,
    this.rating,
    this.consultationFee,
    required this.createdAt,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    email,
    fullName,
    phoneNumber,
    role,
    profilePicture,
    bio,
    location,
    specialization,
    medicalLicense,
    yearsOfExperience,
    rating,
    consultationFee,
    createdAt,
  ];
}
