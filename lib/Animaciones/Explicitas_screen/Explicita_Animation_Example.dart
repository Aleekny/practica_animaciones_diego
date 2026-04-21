import 'package:flutter/material.dart';

// EXPLICACION GAEL ORTEGA: cargamos material para los widgets base
class ExplicitAnimationScreen extends StatefulWidget {
  // EXPLICACION GAEL ORTEGA: statefulwidget para controlar la animacion manualmente
  const ExplicitAnimationScreen({super.key});

  @override
  State<ExplicitAnimationScreen> createState() =>
      _ExplicitAnimationScreenState();
}

class _ExplicitAnimationScreenState extends State<ExplicitAnimationScreen>
    with SingleTickerProviderStateMixin {
  // EXPLICACION GAEL ORTEGA: el mixin ayuda a sincronizar el tiempo de la animacion

  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    // EXPLICACION GAEL ORTEGA: configuramos el controlador con 1.5 segundos de duracion
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // EXPLICACION GAEL ORTEGA: el tween define que el cuadro ira de 120 a 280 pixeles
    _sizeAnimation = Tween<double>(begin: 120, end: 280).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutQuart),
    );
  }

  @override
  void dispose() {
    // EXPLICACION GAEL ORTEGA: liberamos el controlador para que no gaste memoria
    _controller.dispose();
    super.dispose();
  }

  void _toggleAnimation() {
    // EXPLICACION GAEL ORTEGA: funcion para alternar entre expandir y encoger
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    _isExpanded = !_isExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animacion Explicita Personalizada')),
      backgroundColor: const Color(0xFF0D0D0D), // fondo casi negro
      body: Center(
        child: GestureDetector(
          onTap: _toggleAnimation,
          child: AnimatedBuilder(
            // EXPLICACION GAEL ORTEGA: el builder actualiza el cuadro cada que cambia el valor
            animation: _sizeAnimation,
            builder: (context, child) {
              return Container(
                width: _sizeAnimation.value,
                height: _sizeAnimation.value,
                decoration: BoxDecoration(
                  // EXPLICACION GAEL ORTEGA: usamos un gradiente de morado a gris oscuro
                  gradient: const LinearGradient(
                    colors: [Colors.purple, Color(0xFF303030)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25), // bordes redondeados
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(
                        0.6,
                      ), // sombra roja estilo underground
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                  border: Border.all(color: Colors.pinkAccent, width: 1.5),
                ),
                // Se quito el texto para que solo se vea el diseño del cuadro
              );
            },
          ),
        ),
      ),
    );
  }
}
