import 'package:flutter/material.dart';
import 'dart:math';
/// Punto de entrada principal de la aplicación
/// Esta es la primera función que se ejecuta cuando inicia la app
void main() {
  runApp(const MyApp());
}

/// Enumeración que define los diferentes estados/pantallas de la aplicación
/// Usar un enum es una buena práctica para manejar estados finitos y evitar errores
enum AppState {
  principal, // Estado inicial con los 3 botones
  pantalla1, // Primer estado secundario
  pantalla2, // Segundo estado secundario
  pantalla3, // Tercer estado secundario
  pantalla4,
  pantalla5,
  pantalla6,
}

/// Widget raíz de la aplicación (sin estado - StatelessWidget)
/// Este widget configura el tema y la estructura base de la app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título de la aplicación (se muestra en el task manager del dispositivo)
      title: 'App Multi-Estado',

      // Configuración del tema visual de la aplicación
      theme: ThemeData(
        // Genera un esquema de colores basado en un color semilla
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // Usa Material 3 para un diseño moderno
        useMaterial3: true,
      ),

      // Define la pantalla inicial de la aplicación
      home: const PaginaPrincipal(),
    );
  }
}

/// Widget principal con estado (StatefulWidget)
/// Este widget puede cambiar su estado interno y reconstruirse cuando sea necesario
class PaginaPrincipal extends StatefulWidget {
  const PaginaPrincipal({super.key});

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

/// Clase State que maneja el estado mutable de PaginaPrincipal
/// Aquí es donde se guarda y gestiona el estado actual de la aplicación
class _PaginaPrincipalState extends State<PaginaPrincipal> with TickerProviderStateMixin {
  // Controladores para las diferentes animaciones
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;
  late AnimationController _bounceController;
  late AnimationController _flipController;

  // Animaciones
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _flipAnimation;

  // Variable que guarda el estado actual de la aplicación
  // Inicialmente está en el estado principal
  AppState _estadoActual = AppState.principal;

  @override
  void initState() {
    super.initState();
    
    // Inicializar controladores
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _rotateController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _flipController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // Configurar animaciones
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(_fadeController);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(_slideController);

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(_scaleController);

    _rotateAnimation = Tween<double>(begin: 0.0, end: 2 * pi)
        .animate(_rotateController);

    _bounceAnimation = CurvedAnimation(
      parent: _bounceController,
      curve: Curves.elasticOut,
    );

    _flipAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(_flipController);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    _bounceController.dispose();
    _flipController.dispose();
    super.dispose();
  }

  /// Método para cambiar el estado de la aplicación
  /// Parámetro: nuevoEstado - El estado al que queremos cambiar
  void _cambiarEstado(AppState nuevoEstado) {
    switch (nuevoEstado) {
      case AppState.pantalla1:
        _fadeController.forward();
      case AppState.pantalla2:
        _slideController.forward();
      case AppState.pantalla3:
        _scaleController.forward();
      case AppState.pantalla4:
        _rotateController.forward();
      case AppState.pantalla5:
        _bounceController.forward();
      case AppState.pantalla6:
        _flipController.forward();
      default:
        break;
    }

    setState(() {
      // setState() le indica a Flutter que el estado cambió
      // y que debe reconstruir el widget con los nuevos valores
      _estadoActual = nuevoEstado;
    });
  }

  /// Método para volver al estado principal desde cualquier otra pantalla
  void _volverAlInicio() {
    _cambiarEstado(AppState.principal);
  }

  @override
  Widget build(BuildContext context) {
    // Switch expression que retorna el widget apropiado según el estado actual
    // Es una forma elegante y clara de manejar múltiples estados
    return switch (_estadoActual) {
      AppState.principal => _buildPantallaPrincipal(),
      AppState.pantalla1 => _buildPantalla1(),
      AppState.pantalla2 => _buildPantalla2(),
      AppState.pantalla3 => _buildPantalla3(),
      AppState.pantalla4 => _buildPantalla4(),
      AppState.pantalla5 => _buildPantalla5(),
      AppState.pantalla6 => _buildPantalla6(),
    };
  }

  /// ============================================================================
  /// SCAFFOLD PRINCIPAL
  /// Pantalla inicial que muestra los 3 botones para navegar a otros estados
  /// ============================================================================
  Widget _buildPantallaPrincipal() {
    return Scaffold(
      // AppBar: Barra superior de la aplicación
      appBar: AppBar(
        // Título centrado en la barra superior
        title: const Text('Pantalla Principal'),
        // Color de fondo de la barra usando el color primario del tema
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Centra el título en la barra (especialmente útil para iOS)
        centerTitle: true,
      ),

      // Body: Contenido principal de la pantalla
      body: Center(
        // Padding: Añade espacio alrededor del contenido para mejor visualización
        child: Padding(
          padding: const EdgeInsets.all(20.0),

          // Column: Organiza los widgets hijos en una columna vertical
          child: Column(
            // Centra los elementos verticalmente en la pantalla
            mainAxisAlignment: MainAxisAlignment.center,
            // Extiende la columna al ancho completo disponible
            crossAxisAlignment: CrossAxisAlignment.stretch,

            // Lista de widgets hijos
            children: [
              // Widget de texto para el título principal
              const Text(
                'Selecciona una opción',
                // TextAlign.center centra el texto horizontalmente
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              // SizedBox: Crea un espacio vacío entre widgets
              const SizedBox(height: 40),

              // Primer botón - Lleva al Estado 1
              ElevatedButton(
                // onPressed: Función que se ejecuta al presionar el botón
                onPressed: () => _cambiarEstado(AppState.pantalla1),
                // Estilo del botón
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 61, 61, 62),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Ir a Pantalla 1',
                  style: TextStyle(fontSize: 18),
                ),
              ),

              // Espacio entre botones
              const SizedBox(height: 20),

              // Segundo botón - Lleva al Estado 2
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla2),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Ir a Pantalla 2',
                  style: TextStyle(fontSize: 18),
                ),
              ),

              // Espacio entre botones
              const SizedBox(height: 20),

              // Tercer botón - Lleva al Estado 3
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla3),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Ir a Pantalla 3',
                  style: TextStyle(fontSize: 18),
                ),
              ),

                            // Espacio entre botones
              const SizedBox(height: 20),

              // Segundo botón - Lleva al Estado 4
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla4),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.orangeAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Ir a Pantalla 4 de santy',
                  style: TextStyle(fontSize: 18),
                ),
              ),

                            // Espacio entre botones
              const SizedBox(height: 20),

              // Segundo botón - Lleva al Estado 5
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla5),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.lightGreenAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Ir a Pantalla 5 de santy',
                  style: TextStyle(fontSize: 18),
                ),
              ),
                            // Espacio entre botones
              const SizedBox(height: 20),

              // Segundo botón - Lleva al Estado 6
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla6),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.purpleAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Ir a Pantalla 6 de santy',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ============================================================================
  /// SCAFFOLD ESTADO 1
  /// Primera pantalla secundaria con título, contenedor y botón de regreso
  /// ============================================================================
  Widget _buildPantalla1() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        // AppBar con el título del estado 1
        appBar: AppBar(
          title: const Text('Pantalla 1'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Body con el contenido del estado 1
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            // Column principal que contiene todos los elementos
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Widget de título para esta pantalla
                const Text(
                  '¡Bienvenido a la Pantalla 1!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  textAlign: TextAlign.center,
                ),

                // Espacio entre el título y el contenedor
                const SizedBox(height: 30),

                // Container: Widget que permite aplicar decoración y dimensiones
                Container(
                  // Añade padding interno al contenedor
                  padding: const EdgeInsets.all(20),

                  // Decoración del contenedor (borde, color de fondo, sombra)
                  decoration: BoxDecoration(
                    // Color de fondo del contenedor
                    color: Colors.blue.shade50,
                    // Bordes redondeados
                    borderRadius: BorderRadius.circular(16),
                    // Sombra para dar efecto de profundidad
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  // Column dentro del contenedor
                  child: Column(
                    children: [
                      // Widget de texto para párrafo informativo
                      const Text(
                        'Esta es la primera pantalla de la aplicación. '
                        'Aquí puedes mostrar información específica del estado 1. '
                        'Los contenedores permiten agrupar widgets y aplicar estilos '
                        'como bordes, sombras y colores de fondo.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),

                      // Espacio entre el texto y el botón
                      const SizedBox(height: 20),

                      // Botón para volver a la pantalla principal
                      ElevatedButton.icon(
                        onPressed: _volverAlInicio,
                        // icon: Añade un ícono al botón (flecha hacia atrás)
                        icon: const Icon(Icons.arrow_back),
                        label: const Text(
                          'Volver al Inicio',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ============================================================================
  /// SCAFFOLD ESTADO 2
  /// Segunda pantalla secundaria con título, contenedor y botón de regreso
  /// ============================================================================
  Widget _buildPantalla2() {
    return SlideTransition(
      position: _slideAnimation,
      child: Scaffold(
        // AppBar con el título del estado 2
        appBar: AppBar(
          title: const Text('Pantalla 2'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Body con el contenido del estado 2
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            // Column principal que contiene todos los elementos
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Widget de título para esta pantalla
                const Text(
                  '¡Bienvenido a la Pantalla 2!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),

                // Espacio entre el título y el contenedor
                const SizedBox(height: 30),

                // Container decorado con el contenido
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  // Column dentro del contenedor
                  child: Column(
                    children: [
                      // Widget de texto para párrafo informativo
                      const Text(
                        'Esta es la segunda pantalla de la aplicación. '
                        'Cada pantalla mantiene su propio diseño y colores. '
                        'El manejo de estados permite que la aplicación sea '
                        'interactiva y responda a las acciones del usuario de '
                        'manera eficiente y organizada.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),

                      // Espacio entre el texto y el botón
                      const SizedBox(height: 20),

                      // Botón para volver a la pantalla principal
                      ElevatedButton.icon(
                        onPressed: _volverAlInicio,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text(
                          'Volver al Inicio',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ============================================================================
  /// SCAFFOLD ESTADO 3
  /// Tercera pantalla secundaria con título, contenedor y botón de regreso
  /// ============================================================================
  Widget _buildPantalla3() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Scaffold(
        // AppBar con el título del estado 3
        appBar: AppBar(
          title: const Text('Pantalla 3'),
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Body con el contenido del estado 3
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            // Column principal que contiene todos los elementos
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Widget de título para esta pantalla
                const Text(
                  '¡Bienvenido a la Pantalla 3!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                  textAlign: TextAlign.center,
                ),

                // Espacio entre el título y el contenedor
                const SizedBox(height: 30),

                // Container decorado con el contenido
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  // Column dentro del contenedor
                  child: Column(
                    children: [
                      // Widget de texto para párrafo informativo
                      const Text(
                        'Esta es la tercera pantalla de la aplicación. '
                        'El uso de setState() permite que Flutter redibuje solo '
                        'las partes necesarias de la interfaz, haciendo que las '
                        'aplicaciones sean rápidas y eficientes. Esta es una de '
                        'las características principales de Flutter.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),

                      // Espacio entre el texto y el botón
                      const SizedBox(height: 20),

                      // Botón para volver a la pantalla principal
                      ElevatedButton.icon(
                        onPressed: _volverAlInicio,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text(
                          'Volver al Inicio',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  /// ============================================================================
  /// SCAFFOLD ESTADO 4
  /// Tercera pantalla secundaria con título, contenedor y botón de regreso
  /// ============================================================================
  Widget _buildPantalla4() {
    return RotationTransition(
      turns: _rotateAnimation,
      child: Scaffold(
        // AppBar con el título del estado 1
        appBar: AppBar(
          title: const Text('Pantalla 4'),
          backgroundColor: Colors.deepPurple, // Nuevo color
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Body con el contenido del estado 1
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            // Column principal que contiene todos los elementos
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Widget de título para esta pantalla
                const Text(
                  '¡Bienvenido a la Pantalla 4!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple, // Combinando con AppBar
                  ),
                  textAlign: TextAlign.center,
                ),

                // Espacio entre el título y el contenedor
                const SizedBox(height: 30),

                // Container: Widget que permite aplicar decoración y dimensiones
                Container(
                  // Añade padding interno al contenedor
                  padding: const EdgeInsets.all(20),

                  // Decoración del contenedor (borde, color de fondo, sombra)
                  decoration: BoxDecoration(
                    // Color de fondo del contenedor
                    color: Colors.deepPurple.shade50, // Fondo más suave
                    // Bordes redondeados
                    borderRadius: BorderRadius.circular(16),
                    // Sombra para dar efecto de profundidad
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  // Column dentro del contenedor
                  child: Column(
                    children: [
                      // Widget de texto para párrafo informativo
                      const Text(
                        'Esta es la primera pantalla de la aplicación. '
                        'Aquí puedes mostrar información específica del estado 1. '
                        'Los contenedores permiten agrupar widgets y aplicar estilos '
                        'como bordes, sombras y colores de fondo.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),

                      // Espacio entre el texto y el botón
                      const SizedBox(height: 20),

                      // Botón para volver a la pantalla principal
                      ElevatedButton.icon(
                        onPressed: _volverAlInicio,
                        // icon: Añade un ícono al botón (flecha hacia atrás)
                        icon: const Icon(Icons.arrow_back),
                        label: const Text(
                          'Volver al Inicio',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
    /// ============================================================================
  /// SCAFFOLD ESTADO 5
  /// Tercera pantalla secundaria con título, contenedor y botón de regreso
  /// ==============================================================================
  Widget _buildPantalla5() {
    return ScaleTransition(
      scale: _bounceAnimation,
      child: Scaffold(
        // AppBar con el título del estado 1
        appBar: AppBar(
          title: const Text('Pantalla 5'),
          backgroundColor: Colors.teal, // Nuevo color
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Body con el contenido del estado 1
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            // Column principal que contiene todos los elementos
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Widget de título para esta pantalla
                const Text(
                  '¡Bienvenido a la Pantalla 5!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal, // Combinando con AppBar
                  ),
                  textAlign: TextAlign.center,
                ),

                // Espacio entre el título y el contenedor
                const SizedBox(height: 30),

                // Container: Widget que permite aplicar decoración y dimensiones
                Container(
                  // Añade padding interno al contenedor
                  padding: const EdgeInsets.all(20),

                  // Decoración del contenedor (borde, color de fondo, sombra)
                  decoration: BoxDecoration(
                    // Color de fondo del contenedor
                    color: Colors.teal.shade50, // Fondo más suave
                    // Bordes redondeados
                    borderRadius: BorderRadius.circular(16),
                    // Sombra para dar efecto de profundidad
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  // Column dentro del contenedor
                  child: Column(
                    children: [
                      // Widget de texto para párrafo informativo
                      const Text(
                        'Esta es la primera pantalla de la aplicación. '
                        'Aquí puedes mostrar información específica del estado 1. '
                        'Los contenedores permiten agrupar widgets y aplicar estilos '
                        'como bordes, sombras y colores de fondo.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),

                      // Espacio entre el texto y el botón
                      const SizedBox(height: 20),

                      // Botón para volver a la pantalla principal
                      ElevatedButton.icon(
                        onPressed: _volverAlInicio,
                        // icon: Añade un ícono al botón (flecha hacia atrás)
                        icon: const Icon(Icons.arrow_back),
                        label: const Text(
                          'Volver al Inicio',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
      /// ============================================================================
  /// SCAFFOLD ESTADO 6
  /// Tercera pantalla secundaria con título, contenedor y botón de regreso
  /// ==============================================================================
  Widget _buildPantalla6() {
    return AnimatedBuilder(
      animation: _flipAnimation,
      builder: (context, child) {
        // angle va desde pi (pantalla "girada") hasta 0 (orientada)
        final double angle = pi * (1 - _flipAnimation.value);
        final Matrix4 transform = Matrix4.identity()
          ..setEntry(3, 2, 0.001) // perspectiva ligera
          ..rotateY(angle);
        return RepaintBoundary(
          child: Transform(
            transform: transform,
            alignment: Alignment.center,
            child: child,
          ),
        );
      },
      // child: se pasa como child para evitar reconstruir contenido estático
      child: Scaffold(
        // AppBar con el título del estado 6
        appBar: AppBar(
          title: const Text('Pantalla 6'),
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Body con el contenido del estado 6
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '¡Bienvenido a la Pantalla 6!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.pink.shade50,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Esta es la sexta pantalla de la aplicación. '
                        'Aquí puedes mostrar información específica del estado 6.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _volverAlInicio,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text(
                          'Volver al Inicio',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
