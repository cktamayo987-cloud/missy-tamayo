
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MissyTamayoApp());
}

class MissyTamayoApp extends StatelessWidget {
  const MissyTamayoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 915),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Missy Tamayo',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF0F2F5),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF1877F2),
            ),
          ),
          home: const HomeScreen(),
          builder: (context, child) {
            return ColoredBox(
              color: const Color(0xFFE4E6EB),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 412),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
