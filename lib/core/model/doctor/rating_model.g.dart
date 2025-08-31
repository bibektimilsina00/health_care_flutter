// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RatingModel _$RatingModelFromJson(Map<String, dynamic> json) => RatingModel(
  id: (json['id'] as num).toInt(),
  rating: (json['rating'] as num).toInt(),
  review: json['review'] as String?,
  communicationRating: (json['communication_rating'] as num?)?.toInt(),
  expertiseRating: (json['expertise_rating'] as num?)?.toInt(),
  timelinessRating: (json['timeliness_rating'] as num?)?.toInt(),
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$RatingModelToJson(RatingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rating': instance.rating,
      'review': instance.review,
      'communication_rating': instance.communicationRating,
      'expertise_rating': instance.expertiseRating,
      'timeliness_rating': instance.timelinessRating,
      'created_at': instance.createdAt,
    };

RatingResponse _$RatingResponseFromJson(Map<String, dynamic> json) =>
    RatingResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: RatingModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RatingResponseToJson(RatingResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
