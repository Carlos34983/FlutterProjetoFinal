import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:projeto_flutter/web/home.dart';
import 'package:projeto_flutter/web/login.dart';
import 'routes.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCeJOmJ7wrI511CPTR8nGF5LlNkSFKRsSY",
      authDomain: "projetoflutter-1cff3.firebaseapp.com",
      projectId: "projetoflutter-1cff3",
      storageBucket: "projetoflutter-1cff3.appspot.com",
      messagingSenderId: "731367378255",
      appId: "1:731367378255:web:032eb9bf9f9a136ed0c93a",
      measurementId: "G-LDB5S42GSZ",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Projeto Flutter com Firebase',
      routes: AppRoutes.routes,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.hasData) {
            return const HomePage();
          } else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}

 




