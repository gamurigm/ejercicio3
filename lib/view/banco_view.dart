import 'package:flutter/material.dart';
import '../controller/banco_controller.dart';
import '../model/cliente_model.dart';
import 'organisms/formulario_cliente.dart';

class BancoView extends StatefulWidget {
  const BancoView({super.key});

  @override
  State<BancoView> createState() => _BancoViewState();
}

class _BancoViewState extends State<BancoView> {
  late final BancoController controller;

  @override
  void initState() {
    super.initState();
    controller = BancoController();
    _cargarClientesIniciales();
  }

  void _cargarClientesIniciales() {
    final clientesIniciales = [
      ClienteModel(
        saldoAnterior: 1000, montoCompras: 500, pagoDepositado: 100, nombre: 'Ana Rodríguez'),
      ClienteModel(
        saldoAnterior: 2000, montoCompras: 800, pagoDepositado: 500, nombre: 'Carlos Pérez'),
      ClienteModel(
        saldoAnterior: 1500, montoCompras: 300, pagoDepositado: 200, nombre: 'María Gómez'),
      ClienteModel(
        saldoAnterior: 3000, montoCompras: 1200, pagoDepositado: 100, nombre: 'Luis Fernández'),
      ClienteModel(
        saldoAnterior: 500, montoCompras: 200, pagoDepositado: 50, nombre: 'Lucía Torres'),
    ];

    double totalIntereses = 0;
    for (var cliente in clientesIniciales) {
      totalIntereses += cliente.calcularInteresGenerado();
    }

    controller.clientes.value = clientesIniciales;
    controller.totalIntereses.value = totalIntereses;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _mostrarFormularioNuevoCliente() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nuevo Cliente'),
        content: SingleChildScrollView(
          child: FormularioCliente(controller: controller),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  void _mostrarDetalleCliente(ClienteModel cliente, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(cliente.nombre.isNotEmpty ? cliente.nombre : 'Cliente ${index + 1}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (cliente.nombre.isNotEmpty)
              const SizedBox.shrink(),
            Text('Saldo Anterior: \$${cliente.saldoAnterior.toStringAsFixed(2)}'),
            Text('Compras: \$${cliente.montoCompras.toStringAsFixed(2)}'),
            Text('Pago Depositado: \$${cliente.pagoDepositado.toStringAsFixed(2)}'),
            const Divider(),
            Text('Saldo Actual: \$${cliente.calcularSaldoActual().toStringAsFixed(2)}', 
                 style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('Pago Mínimo: \$${cliente.calcularPagoMinimo().toStringAsFixed(2)}'),
            Text('Pago sin Intereses: \$${cliente.calcularPagoSinIntereses().toStringAsFixed(2)}'),
            Text('Interés Generado: \$${cliente.calcularInteresGenerado().toStringAsFixed(2)}',
                 style: TextStyle(color: cliente.calcularInteresGenerado() > 0 ? Colors.red : Colors.green)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banco Bandido de Peluche'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ValueListenableBuilder<List<ClienteModel>>(
              valueListenable: controller.clientes,
              builder: (context, clientes, _) {
                int clientesMorosos = clientes.where((c) => c.esMoroso()).length;
                int clientesAlCorriente = clientes.length - clientesMorosos;
                
                return Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'RESUMEN GENERAL',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        Text('Total de Clientes: ${clientes.length}'),
                        Text('Clientes Morosos: $clientesMorosos'),
                        Text('Clientes al Corriente: $clientesAlCorriente'),
                        const SizedBox(height: 8),
                        ValueListenableBuilder<double>(
                          valueListenable: controller.totalIntereses,
                          builder: (context, total, _) {
                            double multas = clientesMorosos * 200.0;
                            double intereses = total - multas;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '💰 TOTAL INTERESES GANADOS: \$${total.toStringAsFixed(2)}',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                Text('    (Intereses: \$${intereses.toStringAsFixed(2)} + Multas: \$${multas.toStringAsFixed(2)})'),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ValueListenableBuilder<List<ClienteModel>>(
                valueListenable: controller.clientes,
                builder: (context, clientes, _) {
                  if (clientes.isEmpty) {
                    return const Center(
                      child: Text('No hay clientes registrados'),
                    );
                  }
                  return ListView.builder(
                    itemCount: clientes.length,
                    itemBuilder: (context, index) {
                      final cliente = clientes[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(cliente.nombre.isNotEmpty
                              ? cliente.nombre
                              : 'Cliente ${index + 1}'),
                          subtitle: Text('Saldo Actual: \$${cliente.calcularSaldoActual().toStringAsFixed(2)}'),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () => _mostrarDetalleCliente(cliente, index),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarFormularioNuevoCliente,
        icon: const Icon(Icons.add),
        label: const Text('Agregar cliente'),
      ),
    );
  }
}
