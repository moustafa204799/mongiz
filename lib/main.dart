import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'services/database_service.dart';
import 'services/notification_service.dart';
import 'cubits/shift_cubit.dart';
import 'cubits/places/places_cubit.dart';
import 'cubits/work_log_cubit.dart';
import 'cubits/calendar_cubit.dart';
import 'pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  print("[DEBUG MAIN] starting...");
  
  // Initialize date formatting for Arabic locale
  await initializeDateFormatting('ar_EG', null);
  print("[DEBUG MAIN] Date formatting initialized.");

  // Initialize Isar Database Service
  final dbService = DatabaseService();
  print("[DEBUG MAIN] Database service init starting...");
  await dbService.init();
  print("[DEBUG MAIN] Database service init finished.");

  // Initialize Notification Service
  try {
    await NotificationService().init();
  } catch (e) {
    print("[DEBUG MAIN] Notification init failed: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("[DEBUG MYAPP] building...");
    return MultiBlocProvider(
      providers: [
        BlocProvider<PlacesCubit>(
          create: (context) => PlacesCubit(),
        ),
        BlocProvider<ShiftCubit>(
          create: (context) => ShiftCubit(),
        ),
        BlocProvider<WorkLogCubit>(
          create: (context) => WorkLogCubit(),
        ),
        BlocProvider<CalendarCubit>(
          create: (context) => CalendarCubit(),
        ),
      ],
      child: MaterialApp(
        title: 'مُنجِز (Munjiz)',
        navigatorKey: NotificationService.navigatorKey,
        debugShowCheckedModeBanner: false,
        
        // Localization config for Arabic language support
        locale: const Locale('ar', 'EG'),
        supportedLocales: const [
          Locale('ar', 'EG'),
          Locale('en', 'US'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        
        // Theme config utilizing Cairo font and sleek dark mode aesthetics
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Cairo',
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0F172A),
          colorScheme: const ColorScheme.dark(
            primary: Colors.blueAccent,
            secondary: Color(0xFF10B981),
            surface: Color(0xFF1E293B),
            onSurface: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1E293B),
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.white),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}
