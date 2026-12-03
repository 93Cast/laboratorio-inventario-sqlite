
import 'package:flutter/material.dart';

import '../models/producto.dart';
import '../database/database_helper.dart';

class FormularioProductoScreen extends StatefulWidget {
  final Producto? producto;

  const FormularioProductoScreen({
    super.key,
    this.producto,
  });

  @override
  State<FormularioProductoScreen> createState() =>
      _FormularioProductoScreenState();
}

class _FormularioProductoScreenState
    extends State<FormularioProductoScreen> {

  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  final _cantidadController = TextEditingController();

  bool _guardando = false;

  bool get _esEdicion => widget.producto != null;

  @override
  void initState() {
    super.initState();

    // Cargar datos cuando se edita un producto
    if (_esEdicion) {
      final producto = widget.producto!;

      _nombreController.text = producto.nombre;
      _descripcionController.text = producto.descripcion;
      _precioController.text = producto.precio.toString();
      _cantidadController.text = producto.cantidad.toString();
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _cantidadController.dispose();

    super.dispose();
  }

  // Guardar o actualizar producto
  Future<void> _guardarProducto() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _guardando = true;
    });

    try {
      final producto = Producto(
        id: widget.producto?.id,
        nombre: _nombreController.text.trim(),
        descripcion: _descripcionController.text.trim(),
        precio: double.parse(
          _precioController.text.trim(),
        ),
        cantidad: int.parse(
          _cantidadController.text.trim(),
        ),
      );

      if (_esEdicion) {
        await DatabaseHelper.instance.actualizarProducto(
          producto,
        );
      } else {
        await DatabaseHelper.instance.insertarProducto(
          producto,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error al guardar el producto: $e',
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _esEdicion
              ? 'Actualizar producto'
              : 'Registrar producto',
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const Icon(
                Icons.inventory_2,
                size: 65,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              Text(
                _esEdicion
                    ? 'Modificar información del producto'
                    : 'Información del producto',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              // Nombre
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del producto',
                  prefixIcon: Icon(Icons.inventory),
                  border: OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El nombre es obligatorio.';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Descripción
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),

              const SizedBox(height: 18),

              // Precio
              TextFormField(
                controller: _precioController,
                decoration: const InputDecoration(
                  labelText: 'Precio',
                  prefixIcon: Icon(Icons.attach_money),
                  hintText: 'Ejemplo: 3.50',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese un precio numérico.';
                  }

                  final precio = double.tryParse(
                    value.trim(),
                  );

                  if (precio == null || !precio.isFinite) {
                    return 'Ingrese un precio numérico.';
                  }

                  if (precio < 0) {
                    return 'El precio no puede ser negativo.';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Cantidad
              TextFormField(
                controller: _cantidadController,
                decoration: const InputDecoration(
                  labelText: 'Cantidad disponible',
                  prefixIcon: Icon(Icons.numbers),
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese una cantidad entera válida.';
                  }

                  final cantidad = int.tryParse(
                    value.trim(),
                  );

                  if (cantidad == null) {
                    return 'Ingrese una cantidad entera válida.';
                  }

                  if (cantidad < 0) {
                    return 'La cantidad no puede ser negativa.';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Botón guardar / actualizar
              ElevatedButton.icon(
                onPressed: _guardando
                    ? null
                    : _guardarProducto,

                icon: _guardando
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : Icon(
                        _esEdicion
                            ? Icons.save
                            : Icons.add,
                      ),

                label: Text(
                  _guardando
                      ? 'Procesando...'
                      : _esEdicion
                          ? 'Actualizar producto'
                          : 'Guardar producto',
                ),

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
