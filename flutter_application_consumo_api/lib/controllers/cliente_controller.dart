import 'dart:convert'; //trabaja en formato JSON
import 'package:http/http.dart' as http; //Realizar las solicitudes HTTP

//definimos una clase Cliente
class ClienteService {
  // CAMBIO 1: Usar localhost y el puerto 6001 que mostró tu terminal
  final String baseUrl = "http://localhost:6001/api/clientes";

  Future<http.Response> registrarClientes(
    String nombre,
    String correo,
    String numLic,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/');
    final response = await http.post(
      url,
      // CAMBIO 2: Corregido 'Content-Type' (agregado el guion)
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nombre': nombre,
        'correo': correo,
        'numLic': numLic,
        'password': password,
      }),
    );
    return response;
  }

  Future<Map<String, dynamic>> loginCliente(
    String correo,
    String password,
  ) async {
    // CAMBIO 3: Asegurar que apunte a la ruta de login de tu backend
    final url = Uri.parse('$baseUrl/login');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'correo': correo, 'password': password}),
    );

    final responseData = jsonDecode(response.body);
    print(response.body);

    if (response.statusCode == 200) {
      return {
        'success': true,
        'mensaje': responseData['mensaje'],
        'cliente': responseData['cliente'],
      };
    } else {
      return {
        'success': false,
        'mensaje': responseData['mensaje'] ?? 'Error de credenciales',
      };
    }
  }
}
