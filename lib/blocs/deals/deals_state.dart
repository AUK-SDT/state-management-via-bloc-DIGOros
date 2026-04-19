import 'package:equatable/equatable.dart';
import '../../models/deal.dart';

abstract class DealsState extends Equatable {
  const DealsState();

  @override
  List<Object?> get props => [];
}

class DealsInitial extends DealsState {}

class DealsLoading extends DealsState {}

class DealsLoaded extends DealsState {
  final List<Deal> deals;
  final String? sortBy;

  const DealsLoaded({required this.deals, this.sortBy});

  @override
  List<Object?> get props => [deals, sortBy];
}

class DealsError extends DealsState {
  final String message;

  const DealsError(this.message);

  @override
  List<Object?> get props => [message];
}
