// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String,
  fullName: json['full_name'] as String,
  phoneNumber: json['phone_number'] as String?,
  role: json['role'] as String,
  dateOfBirth: json['date_of_birth'] as String?,
  gender: json['gender'] as String?,
  isActive: json['is_active'] as bool,
  isVerified: json['is_verified'] as bool,
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'full_name': instance.fullName,
  'phone_number': instance.phoneNumber,
  'role': instance.role,
  'date_of_birth': instance.dateOfBirth,
  'gender': instance.gender,
  'is_active': instance.isActive,
  'is_verified': instance.isVerified,
  'created_at': instance.createdAt,
};

UserProfileModel _$UserProfileModelFromJson(Map<String, dynamic> json) =>
    UserProfileModel(
      id: (json['id'] as num).toInt(),
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      phoneNumber: json['phone_number'] as String?,
      role: json['role'] as String,
      profilePicture: json['profile_picture'] as String?,
      bio: json['bio'] as String?,
      location: json['location'] as String?,
      specialization: json['specialization'] as String?,
      medicalLicense: json['medical_license'] as String?,
      yearsOfExperience: (json['years_of_experience'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toDouble(),
      consultationFee: (json['consultation_fee'] as num?)?.toDouble(),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$UserProfileModelToJson(UserProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.fullName,
      'phone_number': instance.phoneNumber,
      'role': instance.role,
      'profile_picture': instance.profilePicture,
      'bio': instance.bio,
      'location': instance.location,
      'specialization': instance.specialization,
      'medical_license': instance.medicalLicense,
      'years_of_experience': instance.yearsOfExperience,
      'rating': instance.rating,
      'consultation_fee': instance.consultationFee,
      'created_at': instance.createdAt,
    };
