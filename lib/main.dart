// import 'package:demo_app/Provider.dart';
import 'package:demo_app/ProviderClass.dart';
import 'package:demo_app/desktop.dart';
import 'package:demo_app/mobile.dart';
import 'package:demo_app/responsive.dart';
// import 'package:demo_app/responsivePage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MainActivity());
}

class MainActivity extends StatelessWidget {
  const MainActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => Pro())],
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: Check(mobile: mobile(), desktop: desktop()),
      ),
    );
  }
}
