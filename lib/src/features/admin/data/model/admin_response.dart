import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
part 'admin_response.g.dart';

@JsonSerializable()
class AdminResponse extends Equatable {
  final int id;
  final String username;
  final int role;

  const AdminResponse({
    required this.id,
    required this.username,
    required this.role,
  });

  @override
  List<Object?> get props => [id];
}
