import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conexión Backend',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _mensaje = 'Presiona el botón para conectar';
  bool _cargando = false;

  // ⚠️ ASEGÚRATE DE PONER TU URL DE RENDER AQUÍ
  final String _urlApi = 'https://mi-primera-prueba-online.onrender.com/api/saludo';

  Future<void> _conectarBackend() async {
    setState(() {
      _cargando = true;
      _mensaje = 'Conectando...';
    });

    try {
      final response = await http.get(Uri.parse(_urlApi));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _mensaje = data['mensaje'];
        });
      } else {
        setState(() {
          _mensaje = 'Error en el servidor: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _mensaje = 'Error de conexión: $e';
      });
    } finally {
      setState(() {
        _cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prueba de Backend')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _mensaje,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              if (_cargando)
                const CircularProgressIndicator()
              else
                ElevatedButton(
                  onPressed: _conectarBackend,
                  child: const Text('Conectar con Render'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}