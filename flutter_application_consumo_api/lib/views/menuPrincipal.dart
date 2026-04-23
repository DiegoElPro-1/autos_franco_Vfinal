import 'package:flutter/material.dart';
import 'package:flutter_application_consumo_api/controllers/autosController.dart';
import 'package:flutter_application_consumo_api/views/loginScreen.dart';
import 'package:flutter_application_consumo_api/views/menuDrawerPerfil.dart';
import 'package:flutter_application_consumo_api/views/medioPago.dart';
import 'package:flutter_application_consumo_api/views/detalleVehiculo.dart';

class MenuPrincipal extends StatefulWidget {
  @override
  _MenuPrincipalState createState() => _MenuPrincipalState();
}

class _MenuPrincipalState extends State<MenuPrincipal> {
  final Color fondo = Color(0xFFAFDDFF);
  final Color primario = Color(0xFF60B5FF);
  final Color secundario = Color(0xFFFFECDB);
  final Color detalle = Color(0xFFFF9149);
  final Color texto = Color(0xFF222222);

  final AutosController autosController = AutosController();
  List<dynamic> listaDeAutos =
      []; // Cambiado a List<dynamic> para mayor flexibilidad
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cargarAutos();
  }

  void cargarAutos() async {
    try {
      final autos = await autosController.obtenerAutosDisponibles();
      print('Datos reales recibidos: $autos');
      setState(() {
        listaDeAutos = autos;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error al cargar autos: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      drawer: MenuDrawerPerfil(),
      appBar: AppBar(
        title: Text('Alquiler de Vehículos'),
        backgroundColor: primario,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: primario),
                hintText: 'Buscar vehículo',
                filled: true,
                fillColor: secundario,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : listaDeAutos.isEmpty
                  ? Center(child: Text("No hay vehículos disponibles"))
                  : ListView.builder(
                      itemCount: listaDeAutos.length,
                      itemBuilder: (BuildContext context, int index) {
                        final auto = listaDeAutos[index];

                        // CORRECCIÓN DE KEYS: Usamos los nombres que vienen del Backend
                        String imgUrl =
                            auto['imagen'] ?? 'https://picsum.photos/200';
                        String marca = auto['marca'] ?? 'Sin Marca';
                        String modelo = auto['modelo'] ?? 'Sin Modelo';
                        String precio = auto['valorAlquiler'].toString();
                        String anio = auto['anio'].toString();

                        return Card(
                          color: Colors.white,
                          margin: EdgeInsets.symmetric(vertical: 5),
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MedioPago(),
                                ),
                              );
                            },
                            leading: Hero(
                              tag: 'auto_$index',
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  imgUrl,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  // Manejo de error si la imagen no carga
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(Icons.directions_car, size: 40),
                                ),
                              ),
                            ),
                            title: Text(
                              '$marca $modelo',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('Año: $anio - \$$precio/día'),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: primario,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
            );
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Alquiler',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Usuario'),
        ],
      ),
    );
  }
}

List<Map<String, dynamic>> listaDeAutos = [
  {
    'imageUrl': 'https://picsum.photos/330/200?ramdom=1',
    'marca': 'Toyota',
    'modelo': 'Corolla',
    'anio': '2022',
    'disponibilidad': 3,
    'precio': '\$99.99/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?ramdom=2',
    'marca': 'Nissan',
    'modelo': 'Sentra',
    'anio': '2021',
    'disponibilidad': 1,
    'precio': '\$89.99/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?ramdom=3',
    'marca': 'Ford',
    'modelo': 'Mustang',
    'anio': '2023',
    'disponibilidad': 0,
    'precio': '\$199.99/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?ramdom=4',
    'marca': 'Chevrolet',
    'modelo': 'Camaro',
    'anio': '2020',
    'disponibilidad': 0,
    'precio': '\$150.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=5',
    'marca': 'Honda',
    'modelo': 'Civic',
    'anio': '2022',
    'disponibilidad': 3,
    'precio': '95.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=6',
    'marca': 'Hyundai',
    'modelo': 'Elantra',
    'anio': '2021',
    'disponibilidad': 3,
    'precio': '75.50/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=7',
    'marca': 'Kia',
    'modelo': 'Sportage',
    'anio': '2023',
    'disponibilidad': 0,
    'precio': '110.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=8',
    'marca': 'Mazda',
    'modelo': 'CX-5',
    'anio': '2022',
    'disponibilidad': 1,
    'precio': '125.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=9',
    'marca': 'Volkswagen',
    'modelo': 'Jetta',
    'anio': '2020',
    'disponibilidad': 1,
    'precio': '85.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=10',
    'marca': 'BMW',
    'modelo': 'Series 3',
    'anio': '2023',
    'disponibilidad': 2,
    'precio': '250.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=11',
    'marca': 'Mercedes-Benz',
    'modelo': 'C-Class',
    'anio': '2022',
    'disponibilidad': 4,
    'precio': '275.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=12',
    'marca': 'Audi',
    'modelo': 'A4',
    'anio': '2021',
    'disponibilidad': 0,
    'precio': '230.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=13',
    'marca': 'Tesla',
    'modelo': 'Model 3',
    'anio': '2023',
    'disponibilidad': 2,
    'precio': '300.00/día',
  },
  {
    'imageUrl': 'https://picsum.photos/330/200?random=14',
    'marca': 'Jeep',
    'modelo': 'Wrangler',
    'anio': '2022',
    'disponibilidad': 3,
    'precio': '180.00/día',
  },
];
