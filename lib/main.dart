import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubits/cart/cart_cubit.dart';
import 'cubits/products/products_cubit.dart';
import 'screens/catalog_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // بدل MultiProvider ← MultiBlocProvider
    // بدل ChangeNotifierProvider ← BlocProvider
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => ProductsCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme:
              ColorScheme.fromSeed(seedColor: const Color(0xFF1B4FE8)),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const CatalogScreen(),
      ),
    );
  }
}
