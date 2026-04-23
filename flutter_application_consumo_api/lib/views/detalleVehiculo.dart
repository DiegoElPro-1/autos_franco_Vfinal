import 'package:flutter/material.dart';
import 'package:flutter_application_consumo_api/themes/app_colors.dart';
import 'package:flutter_application_consumo_api/views/medioPago.dart';

class DetalleVehiculo extends StatelessWidget {
  final Map<String, dynamic> auto;

  const DetalleVehiculo({super.key, required this.auto});

  @override
  Widget build(BuildContext context) {
    bool estaDisponible = auto['disponibilidad'] > 0;

    return Scaffold(
      backgroundColor: AppColors.encabezado,
      appBar: AppBar(
        title: Text("${auto['marca']} ${auto['modelo']}"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 150),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 100),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        auto['marca'],
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.texto,
                        ),
                      ),
                      Text(
                        auto['precio'],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.boton,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Modelo: ${auto['modelo']} - Año: ${auto['anio']}",
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: estaDisponible
                          ? Colors.green.withOpacity(0.1)
                          : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      estaDisponible ? "Disponible" : "Alquilado",
                      style: TextStyle(
                        color: estaDisponible ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  const Text(
                    "Descripción",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Disfruta de la comodidad y seguridad de este ${auto['marca']}. Ideal para viajes familiares o de negocios con un consumo eficiente.",
                    style: TextStyle(color: AppColors.texto.withOpacity(0.7)),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: estaDisponible
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MedioPago(),
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: estaDisponible
                          ? AppColors.boton
                          : Colors.grey[400],
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Text(
                      estaDisponible ? "ALQUILAR VEHÍCULO" : "NO DISPONIBLE",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Hero(
                tag: auto['imageUrl'],
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      auto['imageUrl'],
                      width: 300,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
