import 'package:flutter/material.dart';
import 'package:flutter_iot_cake_fast_app/views/splash_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(FlutterIoTCakeFastapp());
}

class FlutterIoTCakeFastapp extends StatefulWidget {
  const FlutterIoTCakeFastapp({super.key});

  @override
  State<FlutterIoTCakeFastapp> createState() => _FlutterIoTCakeFastappState();
}

class _FlutterIoTCakeFastappState extends State<FlutterIoTCakeFastapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(Theme.of(context).textTheme),
      ),
    );
  }
}
