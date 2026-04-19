import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/deals/deals_bloc.dart';
import 'blocs/deals/deals_event.dart';
import 'blocs/favorites/favorites_bloc.dart';
import 'blocs/favorites/favorites_event.dart';
import 'screens/deals_screen.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DealsBloc>(
          create: (context) => DealsBloc(
            apiService: ApiService(),
          )..add(FetchDeals()),
        ),
        BlocProvider<FavoritesBloc>(
          create: (context) => FavoritesBloc(
            storageService: StorageService(),
          )..add(LoadFavorites()),
        ),
      ],
      child: MaterialApp(
        title: 'Steam Deals',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF171a21),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1b2838),
            foregroundColor: Color(0xFFc7d5e0),
          ),
          cardTheme: const CardThemeData(
            color: Color(0xFF1b2838),
          ),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF66c0f4),
            secondary: Color(0xFF2a475e),
            surface: Color(0xFF1b2838),
            onSurface: Color(0xFFc7d5e0),
          ),
          useMaterial3: true,
        ),
        home: const DealsScreen(),
      ),
    );
  }
}
