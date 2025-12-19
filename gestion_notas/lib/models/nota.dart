// lib/models/nota.dart

class Nota {
  String nombre; // Ej: "Parcial 1", "Quiz 1"
  double valor;  // Valor entre 0.0 y 5.0

  Nota({
    required this.nombre,
    required this.valor,
  }) {
    // Validar que la nota esté en el rango correcto
    if (valor < 0.0 || valor > 5.0) {
      throw Exception('La nota debe estar entre 0.0 y 5.0');
    }
  }

  // Método para verificar si la nota es válida
  bool esValida() {
    return valor >= 0.0 && valor <= 5.0;
  }

  @override
  String toString() {
    return '$nombre: $valor';
  }
}