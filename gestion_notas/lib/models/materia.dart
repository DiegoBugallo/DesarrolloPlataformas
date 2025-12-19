// lib/models/materia.dart

import 'nota.dart';

class Materia {
  String nombre;
  int creditos;
  List<Nota> notas;

  Materia({
    required this.nombre,
    this.creditos = 3, // Valor por defecto
    List<Nota>? notas,
  }) : notas = notas ?? [];

  // Método para agregar una nota
  void agregarNota(Nota nota) {
    notas.add(nota);
  }

  // Método para eliminar una nota por índice
  void eliminarNota(int indice) {
    if (indice >= 0 && indice < notas.length) {
      notas.removeAt(indice);
    }
  }

  // Método para calcular el promedio
  double calcularPromedio() {
    if (notas.isEmpty) {
      return 0.0;
    }

    double suma = 0.0;
    for (var nota in notas) {
      suma += nota.valor;
    }

    return suma / notas.length;
  }

  // Método para verificar si la materia está aprobada
  bool estaAprobada() {
    return calcularPromedio() >= 3.0;
  }

  // Método para obtener el estado de la materia
  String obtenerEstado() {
    if (notas.isEmpty) {
      return 'Sin notas';
    }
    return estaAprobada() ? 'Aprobada' : 'Reprobada';
  }

  // Método para obtener el número de notas
  int cantidadNotas() {
    return notas.length;
  }

  @override
  String toString() {
    return '$nombre - Promedio: ${calcularPromedio().toStringAsFixed(2)} - ${obtenerEstado()}';
  }
}