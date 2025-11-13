import 'package:flutter/material.dart';
import '../../controller/banco_controller.dart';
import '../molecules/labeled_input.dart';
import '../atoms/boton_calcular.dart';

class FormularioCliente extends StatefulWidget {
  final BancoController controller;

  const FormularioCliente({super.key, required this.controller});

  @override
  State<FormularioCliente> createState() => _FormularioClienteState();
}

class _FormularioClienteState extends State<FormularioCliente> {
  final _formKey = GlobalKey<FormState>();

  String? _validateNumero(String? v) {
    if (v == null || v.trim().isEmpty) return 'No puede estar vacío';
    if (double.tryParse(v) == null) return 'Debe ser un número válido';
    if (double.parse(v) < 0) return 'No puede ser negativo';
    return null;
  }

  String? _validateTexto(String? v) {
    if (v == null || v.trim().isEmpty) return 'No puede estar vacío';
    return null;
  }

  void _onAgregar() {
    // Validate first, then ask controller to add and close modal.
    final ok = _formKey.currentState?.validate() ?? false;
    if (!ok) return;

    widget.controller.agregarCliente(_formKey);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cliente agregado')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LabeledInput(
            label: 'Nombre',
            controller: widget.controller.nombreController,
            hintText: 'Nombre completo',
            validator: _validateTexto,
          ),
          const SizedBox(height: 12),
          LabeledInput(
            label: 'Saldo Anterior',
            controller: widget.controller.saldoAnteriorController,
            hintText: '0.00',
            validator: _validateNumero,
          ),
          const SizedBox(height: 12),
          LabeledInput(
            label: 'Monto de Compras',
            controller: widget.controller.montoComprasController,
            hintText: '0.00',
            validator: _validateNumero,
          ),
          const SizedBox(height: 12),
          LabeledInput(
            label: 'Pago Depositado',
            controller: widget.controller.pagoDepositadoController,
            hintText: '0.00',
            validator: _validateNumero,
          ),
          const SizedBox(height: 16),
          BotonCalcular(onPressed: _onAgregar),
        ],
      ),
    );
  }
}
