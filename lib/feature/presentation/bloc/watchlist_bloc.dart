import 'package:diamond_hands_machine_test/feature/data/respository/stock_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {

  final StockRepository _stockRepository;

  WatchlistBloc({required StockRepository stockRepository})
    : _stockRepository = stockRepository,
      super(WatchlistInitial()) {
    on<LoadWatchlist>(_onLoadWatchlist);
    on<ReorderStocks>(_onReorderStocks);
  }

  Future<void> _onLoadWatchlist(
    LoadWatchlist event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());
    try {
      final stocks = await _stockRepository.getWatchlist();
      emit(WatchlistLoaded(stocks));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  Future<void> _onReorderStocks(
    ReorderStocks event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is WatchlistLoaded) {
      try {
        final updatedStocks = await _stockRepository.reorderWatchlist(
          event.oldIndex,
          event.newIndex,
        );
        emit(WatchlistLoaded(updatedStocks));
      } catch (e) {
        emit(WatchlistError(e.toString()));
      }
    }
  }
}
