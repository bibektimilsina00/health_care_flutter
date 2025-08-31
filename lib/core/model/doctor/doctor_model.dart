import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'doctor_model.g.dart';

@JsonSerializable()
class DoctorModel extends Equatable {
  final int id;
  
  @JsonKey(name: 'full_name')
  final String fullName;
  
  final String email;
  final String specialization;
  
  @JsonKey(name: 'years_of_experience')
  final int yearsOfExperience;
  
  final double rating;
  final String location;
  
  @JsonKey(name: 'consultation_fee')
  final double consultationFee;
  
  final String bio;
  
  @JsonKey(name: 'total_ratings')
  final int? totalRatings;
  
  final String? availability;
  final List<String>? languages;
  
  @JsonKey(name: 'conditions_treated')
  final List<String>? conditionsTreated;

  const DoctorModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.specialization,
    required this.yearsOfExperience,
    required this.rating,
    required this.location,
    required this.consultationFee,
    required this.bio,
    this.totalRatings,
    this.availability,
    this.languages,
    this.conditionsTreated,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorModelFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        fullName,
        email,
        specialization,
        yearsOfExperience,
        rating,
        location,
        consultationFee,
        bio,
        totalRatings,
        availability,
        languages,
        conditionsTreated,
      ];
}

@JsonSerializable()
class DoctorSearchResponse extends Equatable {
  final List<DoctorModel> doctors;
  
  @JsonKey(name: 'total_count')
  final int totalCount;
  
  final int page;
  
  @JsonKey(name: 'per_page')
  final int perPage;

  const DoctorSearchResponse({
    required this.doctors,
    required this.totalCount,
    required this.page,
    required this.perPage,
  });

  factory DoctorSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$DoctorSearchResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorSearchResponseToJson(this);

  @override
  List<Object?> get props => [doctors, totalCount, page, perPage];
}

@JsonSerializable()
class TopRatedDoctorsResponse extends Equatable {
  final List<DoctorModel> doctors;

  const TopRatedDoctorsResponse({
    required this.doctors,
  });

  factory TopRatedDoctorsResponse.fromJson(Map<String, dynamic> json) =>
      _$TopRatedDoctorsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TopRatedDoctorsResponseToJson(this);

  @override
  List<Object?> get props => [doctors];
}

@JsonSerializable()
class DoctorsByConditionResponse extends Equatable {
  final String condition;
  final List<DoctorModel> doctors;

  const DoctorsByConditionResponse({
    required this.condition,
    required this.doctors,
  });

  factory DoctorsByConditionResponse.fromJson(Map<String, dynamic> json) =>
      _$DoctorsByConditionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorsByConditionResponseToJson(this);

  @override
  List<Object?> get props => [condition, doctors];
}
