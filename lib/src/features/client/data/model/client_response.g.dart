// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClientResponse _$ClientResponseFromJson(Map<String, dynamic> json) =>
    ClientResponse(
      (json['id'] as num).toInt(),
      (json['telegram_id'] as num).toInt(),
      json['first_name'] as String?,
      json['full_name'] as String?,
      json['language'] as String?,
      json['phone1'] as String?,
      json['phone2'] as String?,
      json['special_id'] as String?,
      json['registration_step'] as String?,
      json['is_active'] as bool?,
      json['is_registered'] as bool?,
      json['occupation'] as String?,
      (json['region_id'] as num?)?.toInt(),
      json['address'] as String?,
    );

Map<String, dynamic> _$ClientResponseToJson(ClientResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'telegram_id': instance.telegramId,
      'first_name': ?instance.firstName,
      'full_name': ?instance.fullName,
      'language': ?instance.language,
      'phone1': ?instance.phone1,
      'phone2': ?instance.phone2,
      'special_id': ?instance.specialId,
      'registration_step': ?instance.registrationStep,
      'is_active': ?instance.isActive,
      'is_registered': ?instance.isRegistered,
      'occupation': ?instance.occupation,
      'region_id': ?instance.regionId,
      'address': ?instance.address,
    };
