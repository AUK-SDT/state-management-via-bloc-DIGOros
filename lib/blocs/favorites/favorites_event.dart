import 'package:equatable/equatable.dart';
import '../../models/deal.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoritesEvent {
  const LoadFavorites();
}

class AddFavorite extends FavoritesEvent {
  final Deal deal;
  final int priority;

  const AddFavorite({required this.deal, required this.priority});

  @override
  List<Object?> get props => [deal, priority];
}

class RemoveFavorite extends FavoritesEvent {
  final String dealID;

  const RemoveFavorite({required this.dealID});

  @override
  List<Object?> get props => [dealID];
}
