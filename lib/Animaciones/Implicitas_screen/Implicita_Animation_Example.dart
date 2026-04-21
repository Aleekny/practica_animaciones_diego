import 'package:flutter/material.dart';

// codigo modificado por gael ortega
class ImplicitaAnimationExample extends StatefulWidget {
  const ImplicitaAnimationExample({super.key});

  @override
  State<ImplicitaAnimationExample> createState() =>
      _ImplicitaAnimationExampleState();
}

class _ImplicitaAnimationExampleState extends State<ImplicitaAnimationExample> {
  // variable para controlar el estado del tamaño y color
  bool _activo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animacion Implicita Personalizada')),
      backgroundColor: const Color(0xFF050505), // fondo negro total
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              // activamos el cambio de estado con el toque
              _activo = !_activo;
            });
          },
          child: AnimatedContainer(
            // duracion un poco mas rapida para que se sienta mas reactivo
            duration: const Duration(milliseconds: 700),
            curve: Curves.fastOutSlowIn,
            width: _activo ? 280 : 120,
            height: _activo ? 280 : 120,
            decoration: BoxDecoration(
              // alternamos entre naranja/negro y rojo/rosa
              color: _activo ? Colors.orange : Colors.black,
              borderRadius: _activo
                  ? BorderRadius.circular(20)
                  : BorderRadius.circular(60),
              border: Border.all(
                color: _activo ? Colors.red : Colors.pinkAccent,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: _activo
                      ? Colors.red.withOpacity(0.8)
                      : Colors.orange.withOpacity(0.4),
                  blurRadius: 25,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                _activo ? Icons.whatshot : Icons.bolt,
                color: Colors.white,
                size: _activo ? 60 : 30,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
