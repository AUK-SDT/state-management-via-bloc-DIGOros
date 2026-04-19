import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'deals_event.dart';
import 'deals_state.dart';

class DealsBloc extends Bloc<DealsEvent, DealsState> {
  final ApiService apiService;

  DealsBloc({required this.apiService}) : super(DealsInitial()) {
    on<FetchDeals>(_onFetchDeals);
    on<SearchDeals>(_onSearchDeals);
    on<SortDeals>(_onSortDeals);
  }

  Future<void> _onFetchDeals(FetchDeals event, Emitter<DealsState> emit) async {
    emit(DealsLoading());
    try {
      final deals = await apiService.fetchTopSteamDeals();
      if (deals.isEmpty) {
        emit(const DealsError('No deals found.'));
      } else {
        emit(DealsLoaded(deals: deals));
      }
    } catch (e) {
      emit(DealsError(e.toString()));
    }
  }

  Future<void> _onSearchDeals(SearchDeals event, Emitter<DealsState> emit) async {
    emit(DealsLoading());
    try {
      final deals = await apiService.searchDeals(event.query);
      if (deals.isEmpty) {
        emit(const DealsError('No results found for your search.'));
      } else {
        emit(DealsLoaded(deals: deals));
      }
    } catch (e) {
      emit(DealsError(e.toString()));
    }
  }

  Future<void> _onSortDeals(SortDeals event, Emitter<DealsState> emit) async {
    emit(DealsLoading());
    try {
      final deals = await apiService.fetchTopSteamDeals(sortBy: event.sortBy);
      if (deals.isEmpty) {
        emit(const DealsError('No deals found for this sorting.'));
      } else {
        emit(DealsLoaded(deals: deals, sortBy: event.sortBy));
      }
    } catch (e) {
      emit(DealsError(e.toString()));
    }
  }
}
