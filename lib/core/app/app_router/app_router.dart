import 'package:diamond_hands_machine_test/core/app/injection_container.dart'
    as di;
import 'package:diamond_hands_machine_test/feature/presentation/bloc/watchlist_bloc.dart';
import 'package:diamond_hands_machine_test/feature/presentation/bloc/watchlist_event.dart';
import 'package:diamond_hands_machine_test/feature/presentation/pages/edit_watchlist_page.dart';
import 'package:diamond_hands_machine_test/feature/presentation/pages/watchlist_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => BlocProvider(
        create: (context) => di.sl<WatchlistBloc>()..add(LoadWatchlist()),
        child: const WatchlistPage(),
      ),
    ),
    GoRoute(
      path: '/edit',
      builder: (context, state) => BlocProvider.value(
        value: state.extra as WatchlistBloc,
        child: const EditWatchlistPage(),
      ),
    ),
  ],
);
