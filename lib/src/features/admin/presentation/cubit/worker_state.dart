part of 'worker_cubit.dart';

enum WorkerLoadStatus { initial, loading, success, error }

class WorkerState extends Equatable {
  const WorkerState({
    this.status = WorkerLoadStatus.initial,
    this.workers = const [],
    this.message,
  });

  final WorkerLoadStatus status;
  final List<WorkerModel> workers;
  final String? message;

  @override
  List<Object?> get props => [status, workers, message];

  WorkerState copyWith({
    WorkerLoadStatus? status,
    List<WorkerModel>? workers,
    String? message,
  }) {
    return WorkerState(
      status: status ?? this.status,
      workers: workers ?? this.workers,
      message: message ?? this.message,
    );
  }
}
