import 'package:diamond_hands_machine_test/feature/data/respository/stock_repository.dart';
import 'package:diamond_hands_machine_test/feature/presentation/bloc/watchlist_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl
    ..registerLazySingleton<StockRepository>(() => StockRepositoryImpl())
    ..registerFactory(() => WatchlistBloc(stockRepository: sl()));
}


