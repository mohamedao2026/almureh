import 'package:almureh/router/rouer.dart';
import 'package:flutter/material.dart';
import 'package:almureh/dependencies.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'appwrite/appwrite.dart';

/* void main() {
  runApp(const MainApp());
  
} */

void main() {

  initDependencies();

  WidgetsFlutterBinding.ensureInitialized();


  runApp(ProviderScope(child:  const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final router = ref.watch(routerProvider);
        return MaterialApp.router(
          routerConfig: router,
          
        );
      }
    );
  }
}

/* class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
} */
