import 'package:flutter/material.dart';
import 'Animaciones/Implicitas_screen/implicita_animation_example.dart';
import 'Animaciones/Explicitas_screen/explicita_animation_example.dart';

void main() {
  runApp(const AnimacionesApp());
}

class AnimacionesApp extends StatelessWidget {
  const AnimacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo de Animaciones',

      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.redAccent,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple[900],
            foregroundColor: Colors.pink[100],
          ),
        ),
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PROYECTO ANIMACIONES')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Círculo decorativo para que no se vea vacío (Toque extra)
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.grey[850],
                shape: BoxShape.circle,
                border: Border.all(color: Colors.deepPurple, width: 2),
              ),
              child: const Icon(Icons.animation, color: Colors.pink, size: 50),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                side: const BorderSide(
                  color: Colors.red,
                  width: 1,
                ), // Borde rojo
              ),
              child: const Text('VER ANIMACIÓN IMPLÍCITA'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ImplicitaAnimationExample(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                backgroundColor: Colors.grey[900], // Botón casi negro
                foregroundColor: Colors.purple[200], // Texto morado clarito
              ),
              child: const Text('VER ANIMACIÓN EXPLÍCITA'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ExplicitAnimationScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
