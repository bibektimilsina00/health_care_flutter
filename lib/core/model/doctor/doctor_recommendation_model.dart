import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'doctor_model.dart';

part 'doctor_recommendation_model.g.dart';

@JsonSerializable()
class DoctorRecommendationResponse extends Equatable {
  final List<DoctorRecommendationModel> recommendations;

  const DoctorRecommendationResponse({
    required this.recommendations,
  });

  factory DoctorRecommendationResponse.fromJson(Map<String, dynamic> json) =>
      _$DoctorRecommendationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorRecommendationResponseToJson(this);

  @override
  List<Object?> get props => [recommendations];
}

@JsonSerializable()
class DoctorRecommendationModel extends Equatable {
  final DoctorModel doctor;
  
  @JsonKey(name: 'match_score')
  final double matchScore;
  
  @JsonKey(name: 'match_reasons')
  final List<String> matchReasons;
  
  @JsonKey(name: 'estimated_wait_time')
  final String estimatedWaitTime;
  
  @JsonKey(name: 'next_available_slot')
  final String? nextAvailableSlot;

  const DoctorRecommendationModel({
    required this.doctor,
    required this.matchScore,
    required this.matchReasons,
    required this.estimatedWaitTime,
    this.nextAvailableSlot,
  });

  factory DoctorRecommendationModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorRecommendationModelFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorRecommendationModelToJson(this);

  @override
  List<Object?> get props => [
        doctor,
        matchScore,
        matchReasons,
        estimatedWaitTime,
        nextAvailableSlot,
      ];
}
