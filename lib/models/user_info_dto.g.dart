// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoDto _$UserInfoDtoFromJson(Map<String, dynamic> json) => UserInfoDto(
  uid: json['uid'] as String,
  email: json['email'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  avatarUrl: json['avatarUrl'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
);

Map<String, dynamic> _$UserInfoDtoToJson(
  UserInfoDto instance,
) => <String, dynamic>{
  'uid': instance.uid,
  'email': instance.email,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
  'updatedAt': const NullableTimestampConverter().toJson(instance.updatedAt),
  'avatarUrl': instance.avatarUrl,
  'dateOfBirth': instance.dateOfBirth,
  'phoneNumber': instance.phoneNumber,
};
