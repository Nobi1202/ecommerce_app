import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/core/utils/timestamp_convert.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_info_dto.g.dart';

@JsonSerializable()
class UserInfoDto {
  final String uid;
  final String email;
  final String firstName;
  final String lastName;
  @TimestampConverter()
  final Timestamp createdAt;
  @NullableTimestampConverter()
  final Timestamp? updatedAt;
  final String? avatarUrl;
  final String? dateOfBirth;
  final String? phoneNumber;

  const UserInfoDto({
    required this.uid,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.createdAt,
    this.updatedAt,
    this.avatarUrl,
    this.dateOfBirth,
    this.phoneNumber,
  });

  UserInfoDto copyWith({
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? dateOfBirth,
    String? phoneNumber,
  }) => UserInfoDto(
    uid: uid,
    email: email,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    createdAt: createdAt,
    updatedAt: updatedAt,
    avatarUrl: avatarUrl ?? this.avatarUrl,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    phoneNumber: phoneNumber ?? this.phoneNumber,
  );

  factory UserInfoDto.fromJson(Map<String, dynamic> json) =>
      _$UserInfoDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoDtoToJson(this);
}
