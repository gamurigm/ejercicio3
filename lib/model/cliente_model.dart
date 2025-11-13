class ClienteModel {
  final double saldoAnterior;
  final double montoCompras;
  final double pagoDepositado;
  final String nombre; // optional display name for burned data

  ClienteModel({
    required this.saldoAnterior,
    required this.montoCompras,
    required this.pagoDepositado,
    this.nombre = '',
  });

  ClienteModel.empty()
      : saldoAnterior = 0,
        montoCompras = 0,
        pagoDepositado = 0,
        nombre = '';

  double _calcularSaldoBase() {
    return saldoAnterior + montoCompras - pagoDepositado;
  }

  double calcularPagoMinimo() {
    return _calcularSaldoBase() * 0.15;
  }

  bool esMoroso() {
    return pagoDepositado < calcularPagoMinimo();
  }

  double calcularInteresGenerado() {
    if (esMoroso()) {
      return (_calcularSaldoBase() * 0.12) + 200;
    }
    return 0;
  }

  double calcularSaldoActual() {
    return _calcularSaldoBase() + calcularInteresGenerado();
  }

  double calcularPagoSinIntereses() {
    return calcularSaldoActual() * 0.85;
  }
}
