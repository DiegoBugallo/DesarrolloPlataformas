// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import '../models/materia.dart';
import 'agregar_materia_screen.dart';
import 'detalle_materia_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Materia> materias = [];

  void _agregarMateria(Materia materia) {
    setState(() {
      materias.add(materia);
    });
  }

  void _eliminarMateria(int indice) {
    setState(() {
      materias.removeAt(indice);
    });
  }

  void _irAAgregarMateria() async {
    final nuevaMateria = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AgregarMateriaScreen(),
      ),
    );

    if (nuevaMateria != null && nuevaMateria is Materia) {
      _agregarMateria(nuevaMateria);
    }
  }

  void _irADetalle(Materia materia) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalleMateriaScreen(materia: materia),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mis Materias',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${materias.length} ${materias.length == 1 ? 'materia' : 'materias'}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
      body: materias.isEmpty ? _buildEmptyState() : _buildMateriasList(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _irAAgregarMateria,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Nueva Materia', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE8DD),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.school_rounded,
                size: 100,
                color: Color(0xFFFF6B35),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              '¡Comienza tu viaje académico!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3436),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Agrega tu primera materia y empieza a gestionar tus notas de forma sencilla',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Icon(
              Icons.arrow_downward_rounded,
              size: 32,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMateriasList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: materias.length,
      itemBuilder: (context, index) {
        final materia = materias[index];
        return _buildMateriaCard(materia, index);
      },
    );
  }

  Widget _buildMateriaCard(Materia materia, int index) {
    final promedio = materia.calcularPromedio();
    final estado = materia.obtenerEstado();

    Color colorPrincipal;
    Color colorFondo;
    IconData iconoEstado;

    if (materia.notas.isEmpty) {
      colorPrincipal = const Color(0xFF95A5A6);
      colorFondo = const Color(0xFFECF0F1);
      iconoEstado = Icons.pending_outlined;
    } else if (materia.estaAprobada()) {
      colorPrincipal = const Color(0xFF27AE60);
      colorFondo = const Color(0xFFD5F4E6);
      iconoEstado = Icons.check_circle_rounded;
    } else {
      colorPrincipal = const Color(0xFFE74C3C);
      colorFondo = const Color(0xFFFFE8E8);
      iconoEstado = Icons.cancel_rounded;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        child: InkWell(
          onTap: () => _irADetalle(materia),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  colorFondo.withOpacity(0.3),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B35).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.book_rounded,
                        color: Color(0xFFFF6B35),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            materia.nombre,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3436),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.credit_score, size: 16, color: Colors.grey[600]),
                              const SizedBox(width: 4),
                              Text(
                                '${materia.creditos} créditos',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Icon(Icons.assignment_rounded, size: 16, color: Colors.grey[600]),
                              const SizedBox(width: 4),
                              Text(
                                '${materia.cantidadNotas()} ${materia.cantidadNotas() == 1 ? 'nota' : 'notas'}',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_rounded),
                      color: const Color(0xFFE74C3C),
                      onPressed: () => _mostrarDialogoEliminar(index),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorFondo,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colorPrincipal.withOpacity(0.3), width: 2),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Promedio',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              promedio.toStringAsFixed(2),
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: colorPrincipal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: colorPrincipal,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(iconoEstado, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              estado,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _mostrarDialogoEliminar(int indice) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.warning_rounded, color: Color(0xFFFF6B35)),
            SizedBox(width: 12),
            Text('Eliminar Materia'),
          ],
        ),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${materias[indice].nombre}"? Esta acción no se puede deshacer.',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancelar',
              style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              _eliminarMateria(indice);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE74C3C),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Eliminar', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}