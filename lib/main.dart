import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
// import 'package:path_provider/path_provider.dart' as path_provider;
// import 'package:hive/hive.dart';

import 'package:state_management/Views/base_page_view.dart';

void main()  {
  runApp(
      DevicePreview(
        enabled: true,
        tools: const [
          ...DevicePreview.defaultTools,
        ],
        builder: (context) => const ProviderScope(child: MyApp()),
      ),
      // const ProviderScope(child: MyApp())
      );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    MaterialColor colorSwatch = const MaterialColor(0xFF00696c, {
      50: Color(0xFFE0F2F1),
      100: Color(0xFFB2DFDB),
      200: Color(0xFF80CBC4),
      300: Color(0xFF4DB6AC),
      400: Color(0xFF26A69A),
      500: Color(0xFF00696c), // Primary color
      600: Color(0xFF00696c),
      700: Color(0xFF00696c),
      800: Color(0xFF00696c),
      900: Color(0xFF004D40),
    });

    return MaterialApp(
      title: 'State Management',
      theme: ThemeData(
          scaffoldBackgroundColor: const Color.fromARGB(255, 250, 249, 246),
          primarySwatch: colorSwatch,
          primaryColor: const Color(0xFF00696c),
          useMaterial3: true),
      home: const BasePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
