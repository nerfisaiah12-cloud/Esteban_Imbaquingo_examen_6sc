// Importa el paquete principal de Material Design de Flutter para usar widgets visuales.
import 'package:flutter/material.dart';

// Función principal donde inicia la ejecución de cualquier aplicación en Dart/Flutter.
void main() {
  // Ejecuta la aplicación pasando como widget raíz una instancia de AgroinsumosApp.
  runApp(const AgroinsumosApp());
}

// Widget raíz sin estado que configura el tema y la pantalla inicial de la app.
class AgroinsumosApp extends StatelessWidget {
  // Constructor constante con clave opcional para buenas prácticas de Flutter.
  const AgroinsumosApp({super.key});

  // Construye la interfaz del widget raíz.
  @override
  Widget build(BuildContext context) {
    // Retorna un MaterialApp con título y esquema de colores.
    return MaterialApp(
      // Oculta la cinta diagonal "DEBUG" en la esquina superior derecha.
      debugShowCheckedModeBanner: false,
      // Título general de la aplicación.
      title: 'Agroinsumos El Campo S.A.',
      // Define el tema visual basado en Material 3 con tono verde agrícola.
      theme: ThemeData(
        // Genera la paleta de colores a partir de un color semilla verde.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        // Activa los componentes visuales modernos de Material 3.
        useMaterial3: true,
      ),
      // Establece la pantalla de inicio como LoginScreen.
      home: const LoginScreen(),
    );
  }
}

// Pantalla de Login con estado (StatefulWidget) para gestionar campos y validaciones.
class LoginScreen extends StatefulWidget {
  // Constructor constante con clave opcional.
  const LoginScreen({super.key});

  // Crea la instancia de estado asociada a LoginScreen.
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Clase privada que mantiene el estado mutable de LoginScreen.
class _LoginScreenState extends State<LoginScreen> {
// Controlador para leer y manipular el texto ingresado en el campo Usuario.
  final TextEditingController _ctrlUsuario = TextEditingController();

// Controlador para leer y manipular el texto ingresado en el campo Contraseña.
  final TextEditingController _ctrlClave = TextEditingController();

// Libera la memoria de los controladores cuando el widget se destruye.
  @override
  void dispose() {
// Limpia el controlador de usuario.
    _ctrlUsuario.dispose();
// Limpia el controlador de contraseña.
    _ctrlClave.dispose();
// Llama al dispose de la clase padre.
    super.dispose();
  }

// Valida las credenciales ingresadas y navega o muestra un mensaje de error.
  void _validarAcceso() {
// Obtiene el texto de usuario eliminando espacios accidentales al inicio y final.
    final String usuarioIngresado = _ctrlUsuario.text.trim();
// Obtiene el texto de contraseña tal como fue escrito.
    final String claveIngresada = _ctrlClave.text;

// Verifica que el usuario sea tu nombre y apellido y la contraseña sea '1234'.
    if (usuarioIngresado == 'ESTEBAN IMBAQUINGO' && claveIngresada == '1234') {
// Navega a RegistroScreen enviando el nombre de usuario ingresado.
      Navigator.push(
// Contexto actual del árbol de widgets.
        context,
// Ruta material que realiza la transición entre pantallas.
        MaterialPageRoute(
// Construye RegistroScreen pasándole el usuario validado.
          builder: (context) => RegistroScreen(usuario: usuarioIngresado),
        ),
      );
    } else {
// Muestra un SnackBar en la parte inferior si las credenciales son incorrectas.
      ScaffoldMessenger.of(context).showSnackBar(
// Widget SnackBar con el mensaje solicitado por el examen.
        const SnackBar(
// Contenido textual del mensaje de error.
          content: Text('Usuario o contraseña incorrectos'),
// Fondo rojo para destacar visualmente el error.
          backgroundColor: Colors.red,
        ),
      );
    }
  }

// Construye la interfaz gráfica de la pantalla de Login.
  @override
  Widget build(BuildContext context) {
    // Estructura base de pantalla con barra superior y cuerpo.
    return Scaffold(
      // Barra superior con el título exigido en el examen.
      appBar: AppBar(
        // Texto del título en el AppBar.
        title: const Text('Acceso Agroinsumos'),
        // Color de fondo de la barra superior.
        backgroundColor: Colors.green[700],
        // Color del texto e íconos dentro del AppBar.
        foregroundColor: Colors.white,
      ),
      // Cuerpo principal con relleno interior en todos los bordes.
      body: Padding(
        // Espaciado de 20 píxeles alrededor del formulario.
        padding: const EdgeInsets.all(20.0),
        // Columna para organizar los elementos verticalmente.
        child: Column(
          // Centra los hijos verticalmente en la pantalla.
          mainAxisAlignment: MainAxisAlignment.center,
          // Estira los hijos horizontalmente para ocupar el ancho disponible.
          crossAxisAlignment: CrossAxisAlignment.stretch,
          // Lista de widgets que componen el formulario de acceso.
          children: [
            // Ícono representativo del sistema de almacén/agroinsumos.
            const Icon(
              // Ícono de candado/seguridad o tienda.
              Icons.agriculture,
              // Tamaño grande del ícono.
              size: 72,
              // Color verde acorde al tema.
              color: Colors.green,
            ),
            // Separación vertical de 16 píxeles.
            const SizedBox(height: 16),
            // Título descriptivo dentro del cuerpo de acceso.
            const Text(
              // Texto de instrucción al personal.
              'Ingreso de Personal Autorizado',
              // Centra el texto horizontalmente.
              textAlign: TextAlign.center,
              // Estilo tipográfico en negrita y tamaño 18.
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // Separación vertical de 24 píxeles.
            const SizedBox(height: 24),
            // Campo de texto para ingresar el Usuario.
            TextField(
              // Asocia el controlador de usuario.
              controller: _ctrlUsuario,
              // Permite escribir en mayúsculas/texto normal.
              textCapitalization: TextCapitalization.words,
              // Decoración visual con etiqueta y borde.
              decoration: const InputDecoration(
                // Etiqueta del campo Usuario.
                labelText: 'Usuario',
                // Ícono de persona al inicio del campo.
                prefixIcon: Icon(Icons.person),
                // Borde rectangular alrededor del campo.
                border: OutlineInputBorder(),
              ),
            ),
            // Separación vertical de 16 píxeles entre campos.
            const SizedBox(height: 16),
            // Campo de texto para ingresar la Contraseña.
            TextField(
              // Asocia el controlador de contraseña.
              controller: _ctrlClave,
              // Oculta los caracteres de la contraseña por seguridad.
              obscureText: true,
              // Decoración visual con etiqueta y borde.
              decoration: const InputDecoration(
                // Etiqueta del campo Contraseña.
                labelText: 'Contraseña',
                // Ícono de candado al inicio del campo.
                prefixIcon: Icon(Icons.lock),
                // Borde rectangular alrededor del campo.
                border: OutlineInputBorder(),
              ),
            ),
            // Separación vertical de 24 píxeles antes del botón.
            const SizedBox(height: 24),
            // Botón elevado para enviar las credenciales.
            ElevatedButton(
              // Ejecuta la función _validarAcceso al presionar el botón.
              onPressed: _validarAcceso,
              // Estilo visual del botón.
              style: ElevatedButton.styleFrom(
                // Color de fondo del botón.
                backgroundColor: Colors.green[700],
                // Color del texto del botón.
                foregroundColor: Colors.white,
                // Altura interna del botón.
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              // Texto visible del botón según el enunciado.
              child: const Text(
                // Etiqueta exacta "Ingresar".
                'Ingresar',
                // Tamaño de letra del botón.
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Segunda pantalla con estado para capturar y mostrar los datos de un cliente.
class RegistroScreen extends StatefulWidget {
  // Variable final que recibe el nombre de usuario desde LoginScreen.
  final String usuario;

  // Constructor que exige el parámetro usuario mediante required this.usuario.
  const RegistroScreen({super.key, required this.usuario});

  // Crea el estado mutable para RegistroScreen.
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

// Estado privado de RegistroScreen que maneja formulario y visualización reactiva.
class _RegistroScreenState extends State<RegistroScreen> {
  // Controlador para el campo Nombre completo.
  final TextEditingController _ctrlNombre = TextEditingController();

  // Controlador para el campo Cédula.
  final TextEditingController _ctrlCedula = TextEditingController();

  // Controlador para el campo Ciudad.
  final TextEditingController _ctrlCiudad = TextEditingController();

  // Cadena que almacenará el resumen formateado de los datos registrados.
  String _datosMostrados = '';

  // Libera los controladores de texto al cerrar la pantalla.
  @override
  void dispose() {
    // Libera controlador de nombre.
    _ctrlNombre.dispose();
    // Libera controlador de cédula.
    _ctrlCedula.dispose();
    // Libera controlador de ciudad.
    _ctrlCiudad.dispose();
    // Llama al dispose de la clase padre.
    super.dispose();
  }

  // Lee los tres controladores y actualiza la vista usando setState().
  void _mostrarDatosCliente() {
    // Solicita a Flutter que reconstruya la interfaz con los nuevos valores.
    setState(() {
      // Construye el texto con Nombre, Cédula y Ciudad leídos de los controladores.
      _datosMostrados =
      'Nombre: ${_ctrlNombre.text.trim()}\n' // Línea con el nombre completo.
          'Cédula: ${_ctrlCedula.text.trim()}\n' // Línea con el número de cédula.
          'Ciudad: ${_ctrlCiudad.text.trim()}'; // Línea con la ciudad ingresada.
    });
  }

  // Construye la interfaz de la pantalla de Registro de Cliente.
  @override
  Widget build(BuildContext context) {
    // Estructura base de la pantalla de registro.
    return Scaffold(
      // Barra superior con el título exigido por el examen.
      appBar: AppBar(
        // Título exacto en la barra superior.
        title: const Text('Registro de Cliente'),
        // Color de fondo de la barra superior.
        backgroundColor: Colors.green[700],
        // Color del texto y flecha de retroceso.
        foregroundColor: Colors.white,
      ),
      // SingleChildScrollView evita desbordamientos cuando se abre el teclado.
      body: SingleChildScrollView(
        // Margen interior de 20 píxeles en todos los lados.
        padding: const EdgeInsets.all(20.0),
        // Columna principal de elementos del formulario y resultados.
        child: Column(
          // Alinea los elementos a la izquierda por defecto.
          crossAxisAlignment: CrossAxisAlignment.stretch,
          // Lista de widgets en la pantalla de registro.
          children: [
            // Muestra el saludo personalizado con el usuario recibido por constructor.
            Text(
              // Formato exacto "Bienvenido, <usuario>".
              'Bienvenido, ${widget.usuario}',
              // Estilo destacado para el saludo.
              style: const TextStyle(
                // Tamaño de fuente grande.
                fontSize: 20,
                // Peso en negrita.
                fontWeight: FontWeight.bold,
                // Color verde oscuro.
                color: Colors.green,
              ),
            ),
            // Separación vertical de 20 píxeles.
            const SizedBox(height: 20),
            // Campo de texto para el Nombre completo del cliente.
            TextField(
              // Conecta el controlador de nombre.
              controller: _ctrlNombre,
              // Capitaliza la primera letra de cada palabra.
              textCapitalization: TextCapitalization.words,
              // Etiqueta y borde del campo.
              decoration: const InputDecoration(
                // Etiqueta "Nombre completo".
                labelText: 'Nombre completo',
                // Ícono de identificación personal.
                prefixIcon: Icon(Icons.badge),
                // Borde rectangular.
                border: OutlineInputBorder(),
              ),
            ),
            // Separación vertical de 14 píxeles.
            const SizedBox(height: 14),
            // Campo de texto para la Cédula del cliente.
            TextField(
              // Conecta el controlador de cédula.
              controller: _ctrlCedula,
              // Muestra teclado numérico en el dispositivo/emulador.
              keyboardType: TextInputType.number,
              // Etiqueta y borde del campo.
              decoration: const InputDecoration(
                // Etiqueta "Cédula".
                labelText: 'Cédula',
                // Ícono numérico/tarjeta.
                prefixIcon: Icon(Icons.credit_card),
                // Borde rectangular.
                border: OutlineInputBorder(),
              ),
            ),
            // Separación vertical de 14 píxeles.
            const SizedBox(height: 14),
            // Campo de texto para la Ciudad del cliente.
            TextField(
              // Conecta el controlador de ciudad.
              controller: _ctrlCiudad,
              // Capitaliza la primera letra de la ciudad.
              textCapitalization: TextCapitalization.words,
              // Etiqueta y borde del campo.
              decoration: const InputDecoration(
                // Etiqueta "Ciudad".
                labelText: 'Ciudad',
                // Ícono de ubicación geográfica.
                prefixIcon: Icon(Icons.location_city),
                // Borde rectangular.
                border: OutlineInputBorder(),
              ),
            ),
            // Separación vertical de 20 píxeles antes del botón.
            const SizedBox(height: 20),
            // Botón para mostrar los datos ingresados debajo en pantalla.
            ElevatedButton(
              // Llama a _mostrarDatosCliente al presionar el botón.
              onPressed: _mostrarDatosCliente,
              // Estilo visual del botón.
              style: ElevatedButton.styleFrom(
                // Color de fondo verde.
                backgroundColor: Colors.green[700],
                // Texto blanco.
                foregroundColor: Colors.white,
                // Relleno vertical del botón.
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              // Texto del botón según el enunciado.
              child: const Text(
                // Etiqueta "Mostrar datos".
                'Mostrar datos',
                // Tamaño de fuente 16.
                style: TextStyle(fontSize: 16),
              ),
            ),
            // Separación vertical de 24 píxeles.
            const SizedBox(height: 24),
            // Renderiza condicionalmente el bloque de resultados si ya hay datos.
            if (_datosMostrados.isNotEmpty)
            // Contenedor visual para agrupar los datos mostrados.
              Container(
                // Relleno interior de 16 píxeles.
                padding: const EdgeInsets.all(16),
                // Decoración con fondo suave y borde verde.
                decoration: BoxDecoration(
                  // Color de fondo claro.
                  color: Colors.green[50],
                  // Borde fino color verde.
                  border: Border.all(color: Colors.green),
                  // Esquinas redondeadas.
                  borderRadius: BorderRadius.circular(8),
                ),
                // Columna interna con encabezado y datos del cliente.
                child: Column(
                  // Alinea los textos a la izquierda.
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Lista de widgets del resumen.
                  children: [
                    // Encabezado de la sección de datos registrados.
                    const Text(
                      // Título de la tarjeta de datos.
                      'DATOS REGISTRADOS',
                      // Estilo en negrita y tamaño 15.
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.green,
                      ),
                    ),
                    // Pequeña separación de 8 píxeles.
                    const SizedBox(height: 8),
                    // Muestra el texto armado en _mostrarDatosCliente().
                    Text(
                      // Cadena con Nombre, Cédula y Ciudad.
                      _datosMostrados,
                      // Tamaño de fuente legible y espaciado entre líneas.
                      style: const TextStyle(fontSize: 16, height: 1.4),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}