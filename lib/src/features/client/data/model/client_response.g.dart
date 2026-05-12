// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClientResponse _$ClientResponseFromJson(Map<String, dynamic> json) =>
    ClientResponse(
      id: (json['id'] as num).toInt(),
      telegramId: (json['telegram_id'] as num).toInt(),
      firstName: json['first_name'] as String?,
      fullName: json['full_name'] as String?,
      language: json['language'] as String?,
      phone1: json['phone1'] as String?,
      phone2: json['phone2'] as String?,
      specialId: json['special_id'] as String?,
      registrationStep: json['registration_step'] as String?,
      isActive: json['is_active'] as bool?,
      isRegistered: json['is_registered'] as bool?,
      occupation: json['occupation'] as String?,
      regionId: (json['region_id'] as num?)?.toInt(),
      address: json['address'] as String?,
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
