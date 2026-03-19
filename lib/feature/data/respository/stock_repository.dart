import '../model/stock_model.dart';

abstract class StockRepository {
  Future<List<Stock>> getWatchlist();
  Future<List<Stock>> reorderWatchlist(int oldIndex, int newIndex);
}

class StockRepositoryImpl implements StockRepository {
  final List<Stock> _watchlist = [
    const Stock(
      id: '1',
      symbol: 'RELIANCE',
      name: 'Reliance Industries',
      exchange: 'NSE | EQ',
      price: 1374.10,
      changePoints: -4.40,
      changePercentage: -0.32,
      isUp: false,
    ),
    const Stock(
      id: '2',
      symbol: 'HDFCBANK',
      name: 'HDFC Bank',
      exchange: 'NSE | EQ',
      price: 966.85,
      changePoints: 0.85,
      changePercentage: 0.09,
      isUp: true,
    ),
    const Stock(
      id: '3',
      symbol: 'ASIANPAINT',
      name: 'Asian Paints',
      exchange: 'NSE | EQ',
      price: 2537.40,
      changePoints: 6.60,
      changePercentage: 0.26,
      isUp: true,
    ),
    const Stock(
      id: '4',
      symbol: 'Nifty IT',
      name: 'Nifty IT Index',
      exchange: 'IDX',
      price: 35187.30,
      changePoints: 876.86,
      changePercentage: 2.56,
      isUp: true,
    ),
    const Stock(
      id: '5',
      symbol: 'RELIANCE SEP 1880 CE',
      name: 'Reliance Sep 1880 CE',
      exchange: 'NSE | Monthly',
      price: 0.00,
      changePoints: 0.00,
      changePercentage: 0.00,
      isUp: true,
    ),
    const Stock(
      id: '6',
      symbol: 'RELIANCE SEP 1370 PE',
      name: 'Reliance Sep 1370 PE',
      exchange: 'NSE | Monthly',
      price: 19.20,
      changePoints: 1.00,
      changePercentage: 5.49,
      isUp: true,
    ),
    const Stock(
      id: '7',
      symbol: 'MRF',
      name: 'MRF Limited',
      exchange: 'NSE | EQ',
      price: 147625.00,
      changePoints: 550.00,
      changePercentage: 0.37,
      isUp: true,
    ),
    const Stock(
      id: '8',
      symbol: 'MRF',
      name: 'MRF Limited',
      exchange: 'BSE | EQ',
      price: 147439.45,
      changePoints: 463.80,
      changePercentage: 0.32,
      isUp: true,
    ),
  ];

  @override
  Future<List<Stock>> getWatchlist() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_watchlist);
  }

  @override
  Future<List<Stock>> reorderWatchlist(int oldIndex, int newIndex) async {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final Stock item = _watchlist.removeAt(oldIndex);
    _watchlist.insert(newIndex, item);
    return List.from(_watchlist);
  }
}
