// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'client_cubit.dart';

enum ClientStStatus { initial, loading, success, error }

class ClientState extends Equatable {
  const ClientState({
    this.status = ClientStStatus.initial,
    this.message = "",
    this.clients = const [],
  });
  final ClientStStatus status;
  final String message;
  final List<ClientResponse> clients;

  @override
  List<Object> get props => [status, message, clients];

  ClientState copyWith({
    ClientStStatus? status,
    String? message,
    List<ClientResponse>? clients,
  }) {
    return ClientState(
      status: status ?? this.status,
      message: message ?? this.message,
      clients: clients ?? this.clients,
    );
  }
}
