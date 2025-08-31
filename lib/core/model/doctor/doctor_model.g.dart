// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorModel _$DoctorModelFromJson(Map<String, dynamic> json) => DoctorModel(
  id: (json['id'] as num).toInt(),
  fullName: json['full_name'] as String,
  email: json['email'] as String,
  specialization: json['specialization'] as String,
  yearsOfExperience: (json['years_of_experience'] as num).toInt(),
  rating: (json['rating'] as num).toDouble(),
  location: json['location'] as String,
  consultationFee: (json['consultation_fee'] as num).toDouble(),
  bio: json['bio'] as String,
  totalRatings: (json['total_ratings'] as num?)?.toInt(),
  availability: json['availability'] as String?,
  languages: (json['languages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  conditionsTreated: (json['conditions_treated'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$DoctorModelToJson(DoctorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'email': instance.email,
      'specialization': instance.specialization,
      'years_of_experience': instance.yearsOfExperience,
      'rating': instance.rating,
      'location': instance.location,
      'consultation_fee': instance.consultationFee,
      'bio': instance.bio,
      'total_ratings': instance.totalRatings,
      'availability': instance.availability,
      'languages': instance.languages,
      'conditions_treated': instance.conditionsTreated,
    };

DoctorSearchResponse _$DoctorSearchResponseFromJson(
  Map<String, dynamic> json,
) => DoctorSearchResponse(
  doctors: (json['doctors'] as List<dynamic>)
      .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCount: (json['total_count'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  perPage: (json['per_page'] as num).toInt(),
);

Map<String, dynamic> _$DoctorSearchResponseToJson(
  DoctorSearchResponse instance,
) => <String, dynamic>{
  'doctors': instance.doctors,
  'total_count': instance.totalCount,
  'page': instance.page,
  'per_page': instance.perPage,
};

TopRatedDoctorsResponse _$TopRatedDoctorsResponseFromJson(
  Map<String, dynamic> json,
) => TopRatedDoctorsResponse(
  doctors: (json['doctors'] as List<dynamic>)
      .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TopRatedDoctorsResponseToJson(
  TopRatedDoctorsResponse instance,
) => <String, dynamic>{'doctors': instance.doctors};

DoctorsByConditionResponse _$DoctorsByConditionResponseFromJson(
  Map<String, dynamic> json,
) => DoctorsByConditionResponse(
  condition: json['condition'] as String,
  doctors: (json['doctors'] as List<dynamic>)
      .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DoctorsByConditionResponseToJson(
  DoctorsByConditionResponse instance,
) => <String, dynamic>{
  'condition': instance.condition,
  'doctors': instance.doctors,
};
