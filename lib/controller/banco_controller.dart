import 'package:flutter/material.dart';
import '../model/cliente_model.dart';

class BancoController {
  final TextEditingController saldoAnteriorController = TextEditingController();
  final TextEditingController montoComprasController = TextEditingController();
  final TextEditingController pagoDepositadoController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();

  final ValueNotifier<List<ClienteModel>> clientes = ValueNotifier<List<ClienteModel>>([]);
  final ValueNotifier<double> totalIntereses = ValueNotifier<double>(0);

  void agregarCliente(GlobalKey<FormState> formKey) {
    final form = formKey.currentState;
    if (form == null) return;
    
    if (form.validate()) {
      form.save();
      
      final cliente = ClienteModel(
        saldoAnterior: double.parse(saldoAnteriorController.text),
        montoCompras: double.parse(montoComprasController.text),
        pagoDepositado: double.parse(pagoDepositadoController.text),
        nombre: nombreController.text.trim(),
      );

      clientes.value = [...clientes.value, cliente];
      totalIntereses.value += cliente.calcularInteresGenerado();

      saldoAnteriorController.clear();
      montoComprasController.clear();
      pagoDepositadoController.clear();
      nombreController.clear();
    }
  }

  void limpiarDatos() {
    clientes.value = [];
    totalIntereses.value = 0;
  }

  void dispose() {
    saldoAnteriorController.dispose();
    montoComprasController.dispose();
    pagoDepositadoController.dispose();
    nombreController.dispose();
    clientes.dispose();
    totalIntereses.dispose();
  }
}
