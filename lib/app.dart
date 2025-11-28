import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'bloc/auth/auth_bloc.dart';
import 'bloc/auth/auth_event.dart';
import 'bloc/users/users_bloc.dart';
import 'bloc/video/video_call_bloc.dart';
import 'core/services/di/injector.dart';
import 'core/utils/app_routes.dart';
import 'presentation/splash/splash_page.dart';

class HisperAssessmentApp extends StatelessWidget {
  const HisperAssessmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      useMaterial3: true,
      textTheme: GoogleFonts.interTextTheme(),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>()..add(AuthCheckStatus()),
        ),
        BlocProvider<UsersBloc>(
          create: (_) => getIt<UsersBloc>(),
        ),
        BlocProvider<VideoCallBloc>(
          create: (_) => getIt<VideoCallBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Hisper Assessment',
        debugShowCheckedModeBanner: false,
        theme: theme,
        onGenerateRoute: AppRoutes.onGenerateRoute,
        home: const SplashPage(),
      ),
    );
  }
}


