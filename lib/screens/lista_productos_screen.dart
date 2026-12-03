
import 'package:flutter/material.dart';

import '../models/producto.dart';
import '../database/database_helper.dart';
import '../widgets/producto_card.dart';
import 'formulario_producto_screen.dart';

class ListaProductosScreen extends StatefulWidget {
  const ListaProductosScreen({super.key});

  @override
  State<ListaProductosScreen> createState() =>
      _ListaProductosScreenState();
}

class _ListaProductosScreenState
    extends State<ListaProductosScreen> {

  List<Producto> _productos = [];

  bool _cargando = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  // Consultar productos desde SQLite
  Future<void> _cargarProductos() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final productos =
          await DatabaseHelper.instance.obtenerProductos();

      if (!mounted) return;

      setState(() {
        _productos = productos;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'No se pudieron cargar los productos.';
        _cargando = false;
      });
    }
  }

  // Navegar al formulario de registro
  Future<void> _registrarProducto() async {
    final resultado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const FormularioProductoScreen(),
      ),
    );

    if (!mounted) return;

    if (resultado == true) {
      await _cargarProductos();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Producto guardado'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // Navegar al formulario de edición
  Future<void> _editarProducto(Producto producto) async {
    final resultado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioProductoScreen(
          producto: producto,
        ),
      ),
    );

    if (!mounted) return;

    if (resultado == true) {
      await _cargarProductos();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Producto actualizado'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // Confirmar eliminación
  Future<void> _confirmarEliminacion(
    Producto producto,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar producto'),

          content: Text(
            '¿Estás seguro de eliminar "${producto.nombre}"?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (confirmar == true) {
      await _eliminarProducto(producto);
    }
  }

  // Eliminar producto de SQLite
  Future<void> _eliminarProducto(
    Producto producto,
  ) async {
    try {
      if (producto.id == null) {
        throw Exception('Identificador del producto inválido.');
      }

      final filas = await DatabaseHelper.instance
          .eliminarProducto(producto.id!);

      if (!mounted) return;

      if (filas > 0) {
        await _cargarProductos();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Producto eliminado'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al eliminar el producto: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Construir contenido principal
  Widget _construirContenido() {
    // Estado de carga
    if (_cargando) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Estado de error
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 60,
                color: Colors.red,
              ),

              const SizedBox(height: 15),

              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: _cargarProductos,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    // Estado de lista vacía
    if (_productos.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.inventory_2_outlined,
                size: 85,
                color: Colors.grey.shade400,
              ),

              const SizedBox(height: 20),

              const Text(
                'No hay productos registrados',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Presiona el botón + para agregar tu primer producto.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Listado de productos
    return RefreshIndicator(
      onRefresh: _cargarProductos,

      child: ListView.builder(
        padding: const EdgeInsets.all(12),

        itemCount: _productos.length,

        itemBuilder: (context, index) {
          final producto = _productos[index];

          return ProductoCard(
            producto: producto,

            onEditar: () {
              _editarProducto(producto);
            },

            onEliminar: () {
              _confirmarEliminacion(producto);
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Inventario',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: _cargarProductos,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar listado',
          ),
        ],
      ),

      body: _construirContenido(),

      floatingActionButton: FloatingActionButton(
        onPressed: _registrarProducto,
        tooltip: 'Registrar producto',
        child: const Icon(Icons.add),
      ),
    );
  }
}
