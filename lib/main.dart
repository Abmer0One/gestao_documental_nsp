import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDAnupqe0Zh-i7hdkq992mV60fw5Zvk0h4",
      authDomain: "documental-nsp.firebaseapp.com",
      projectId: "documental-nsp",
      storageBucket: "documental-nsp.firebasestorage.app",
      messagingSenderId: "352146845076",
      appId: "1:352146845076:web:2c2c6e9170ee5246ac7381",
      measurementId: "G-77SHPB0JKB",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestão Documental',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
