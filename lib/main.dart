import 'package:app_notas_todo/ui/providers/user_provider.dart';
import 'package:app_notas_todo/util/customs.dart';
import 'package:app_notas_todo/util/go_router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Crear una instancia del UserProvider
  final userProvider = UserProvider();

  // Inicializar datos desde SharedPreferences y backend
  await userProvider.initializeUserData();

  // Ejecutar la app con el provider inicializado
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => userProvider)],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'app notas todo',
      routerConfig: router,
      theme: ThemeData(
        textTheme: GoogleFonts.robotoTextTheme(Theme.of(context).textTheme),
        colorScheme: ColorScheme.fromSeed(seedColor: CustomColors.primary200),
      ),
    );
  }
}
