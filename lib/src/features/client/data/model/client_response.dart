import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
part 'client_response.g.dart';

@JsonSerializable()
class ClientResponse extends Equatable {
  final int id;
  final int telegramId;
  final String? firstName;
  final String? fullName;
  final String? language;
  final String? phone1;
  final String? phone2;
  final String? specialId;
  final String? registrationStep;
  final bool? isActive;
  final bool? isRegistered;
  final String? occupation;
  final int? regionId;
  final String? address;

  const ClientResponse(
    this.id,
    this.telegramId,
    this.firstName,
    this.fullName,
    this.language,
    this.phone1,
    this.phone2,
    this.specialId,
    this.registrationStep,
    this.isActive,
    this.isRegistered,
    this.occupation,
    this.regionId,
    this.address,
  );

  @override
  List<Object?> get props => [id];
}
