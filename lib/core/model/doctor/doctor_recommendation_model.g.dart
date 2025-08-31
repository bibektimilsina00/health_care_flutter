// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_recommendation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorRecommendationResponse _$DoctorRecommendationResponseFromJson(
  Map<String, dynamic> json,
) => DoctorRecommendationResponse(
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => DoctorRecommendationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DoctorRecommendationResponseToJson(
  DoctorRecommendationResponse instance,
) => <String, dynamic>{'recommendations': instance.recommendations};

DoctorRecommendationModel _$DoctorRecommendationModelFromJson(
  Map<String, dynamic> json,
) => DoctorRecommendationModel(
  doctor: DoctorModel.fromJson(json['doctor'] as Map<String, dynamic>),
  matchScore: (json['match_score'] as num).toDouble(),
  matchReasons: (json['match_reasons'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  estimatedWaitTime: json['estimated_wait_time'] as String,
  nextAvailableSlot: json['next_available_slot'] as String?,
);

Map<String, dynamic> _$DoctorRecommendationModelToJson(
  DoctorRecommendationModel instance,
) => <String, dynamic>{
  'doctor': instance.doctor,
  'match_score': instance.matchScore,
  'match_reasons': instance.matchReasons,
  'estimated_wait_time': instance.estimatedWaitTime,
  'next_available_slot': instance.nextAvailableSlot,
};
