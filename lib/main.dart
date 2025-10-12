import 'package:morse_code/utils/exports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Morse Code App',
      home: const SplashScreen(),

      // getPages: [
      //   GetPage(
      //     name: '/dashboard',
      //     page: () => DashboardPage1(),
      //   ),
      //   ],
    );
  }
}