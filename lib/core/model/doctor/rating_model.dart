import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'rating_model.g.dart';

@JsonSerializable()
class RatingModel extends Equatable {
  final int id;
  final int rating;
  final String? review;
  
  @JsonKey(name: 'communication_rating')
  final int? communicationRating;
  
  @JsonKey(name: 'expertise_rating')
  final int? expertiseRating;
  
  @JsonKey(name: 'timeliness_rating')
  final int? timelinessRating;
  
  @JsonKey(name: 'created_at')
  final String createdAt;

  const RatingModel({
    required this.id,
    required this.rating,
    this.review,
    this.communicationRating,
    this.expertiseRating,
    this.timelinessRating,
    required this.createdAt,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) =>
      _$RatingModelFromJson(json);

  Map<String, dynamic> toJson() => _$RatingModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        rating,
        review,
        communicationRating,
        expertiseRating,
        timelinessRating,
        createdAt,
      ];
}

@JsonSerializable()
class RatingResponse extends Equatable {
  final bool success;
  final String message;
  final RatingModel data;

  const RatingResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory RatingResponse.fromJson(Map<String, dynamic> json) =>
      _$RatingResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RatingResponseToJson(this);

  @override
  List<Object?> get props => [success, message, data];
}
