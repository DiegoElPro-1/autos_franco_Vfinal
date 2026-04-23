import 'package:flutter/material.dart';
import 'package:flutter_application_consumo_api/themes/app_colors.dart';

class MedioPago extends StatelessWidget {
  const MedioPago({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.fondo,
      appBar: AppBar(
        title: const Text("Medio de Pago"),
        backgroundColor: AppColors.encabezado,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Seleccione cómo desea pagar su alquiler:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          _metodoPago(
            context,
            "Tarjeta Crédito / Débito",
            Icons.credit_card,
            Colors.blue.shade100,
          ),
          _metodoPago(
            context,
            "PayPal",
            Icons.account_balance_wallet,
            Colors.orange.shade100,
          ),
          _metodoPago(
            context,
            "Transferencia Bancaria",
            Icons.account_balance,
            Colors.green.shade100,
          ),
        ],
      ),
    );
  }

  Widget _metodoPago(
    BuildContext context,
    String nombre,
    IconData icono,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icono, color: AppColors.texto),
        title: Text(
          nombre,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Confirmación"),
              content: Text("Has seleccionado $nombre como método de pago."),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
