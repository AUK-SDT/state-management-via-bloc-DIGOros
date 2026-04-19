import 'package:equatable/equatable.dart';

abstract class DealsEvent extends Equatable {
  const DealsEvent();

  @override
  List<Object?> get props => [];
}

class FetchDeals extends DealsEvent {
  const FetchDeals();
}

class SearchDeals extends DealsEvent {
  final String query;

  const SearchDeals(this.query);

  @override
  List<Object?> get props => [query];
}

class SortDeals extends DealsEvent {
  final String sortBy;

  const SortDeals(this.sortBy);

  @override
  List<Object?> get props => [sortBy];
}
