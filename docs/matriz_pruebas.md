# Matriz de pruebas funcionales — Inventario SQLite

## 1. Datos generales

| Campo | Información |
|---|---|
| Proyecto | Aplicación móvil Inventario |
| Estudiante | Carlos Daniel Castillo Sosa |
| Asignatura | Técnicas de Calidad de Software |
| Tecnologías | Flutter, Dart y SQLite |
| Plataforma | Android |
| Versión de Flutter | 3.47.5 |
| Fecha de ejecución | 02 de diciembre de 2026 |
| Resultado general | 16 de 16 pruebas aprobadas |

## 2. Objetivo

Documentar los resultados de las pruebas funcionales realizadas a la aplicación móvil **Inventario**, verificando las operaciones CRUD, las validaciones de los formularios y la persistencia de la información almacenada mediante SQLite.

## 3. Matriz de pruebas

| ID | Prueba | Resultado obtenido | Estado | Evidencia |
|---|---|---|---|---|
| P01 | Verificar el estado inicial sin productos registrados. | La aplicación muestra el mensaje «No hay productos registrados» cuando la base de datos está vacía. | Aprobada | E1 |
| P02 | Registrar un producto con datos válidos. | Se registra correctamente el producto Cuaderno, con descripción Rayado, precio 3.50 y cantidad 25. | Aprobada | E2 |
| P03 | Consultar los detalles de un producto. | Se visualiza correctamente la información del producto seleccionado. | Aprobada | E3 |
| P04 | Registrar varios productos y comprobar el listado. | Se registran Lápiz, Borrador y Regla. El listado presenta los cuatro productos en orden alfabético. | Aprobada | E3 |
| P05 | Modificar un producto existente. | Se actualiza el precio de Cuaderno a 4.00 y su cantidad a 20. Los cambios se reflejan correctamente. | Aprobada | E4 |
| P06 | Eliminar un producto y confirmar la operación. | Se confirma la eliminación de Regla y el producto deja de aparecer en el listado. | Aprobada | E5 |
| P07 | Cancelar la eliminación de un producto. | Se cancela la eliminación de Lápiz y el producto permanece registrado. | Aprobada | E5 |
| P08 | Registrar un producto sin nombre. | El formulario impide guardar el registro y muestra «El nombre es obligatorio». | Aprobada | E6 |
| P09 | Introducir texto no numérico en el precio. | El formulario rechaza el valor y muestra «Ingrese un precio numérico». | Aprobada | E6 |
| P10 | Introducir un precio negativo. | El formulario impide guardar el producto y muestra «El precio no puede ser negativo». | Aprobada | E6 |
| P11 | Introducir una cantidad decimal o negativa. | El formulario rechaza los valores que no cumplen la validación de cantidad entera no negativa. | Aprobada | E6 |
| P12 | Registrar un producto sin descripción. | La aplicación permite guardar el producto y muestra «Sin descripción» cuando corresponde. | Aprobada | E3 |
| P13 | Cerrar completamente la aplicación. | Se cierra la aplicación desde la vista de aplicaciones recientes para comprobar la persistencia. | Aprobada | E7 |
| P14 | Abrir nuevamente la aplicación y consultar los datos. | Los productos almacenados previamente siguen disponibles después de reiniciar la aplicación. | Aprobada | E7 |
| P15 | Comparar los datos antes y después de cerrar la aplicación. | Se conserva la información registrada y modificada; los productos eliminados no reaparecen. | Aprobada | E4, E5, E7 |
| P16 | Eliminar todos los productos y comprobar el estado vacío después de reiniciar. | Después de eliminar los registros y volver a abrir la aplicación, se mantiene el estado vacío. | Aprobada | E1, E7 |

## 4. Resumen de resultados

| Indicador | Resultado |
|---|---:|
| Total de pruebas ejecutadas | 16 |
| Pruebas aprobadas | 16 |
| Pruebas fallidas | 0 |
| Pruebas pendientes | 0 |
| Porcentaje de aprobación | **100 %** |

## 5. Observaciones generales

- Las operaciones de creación, consulta, actualización y eliminación de productos se ejecutaron correctamente.
- Las validaciones de los campos obligatorios y numéricos impidieron el ingreso de datos no válidos.
- Se comprobó que la descripción puede dejarse vacía y que la aplicación presenta el texto alternativo correspondiente.
- Se verificó la persistencia de los datos después de cerrar y volver a iniciar la aplicación.
- Se comprobó que la aplicación presenta correctamente el estado vacío cuando no existen productos registrados.

## 6. Conclusión

De acuerdo con los resultados obtenidos, la aplicación móvil **Inventario** cumplió satisfactoriamente los 16 casos de prueba funcionales definidos para esta evaluación.

Se verificó el funcionamiento de las operaciones CRUD, las validaciones de entrada, el comportamiento ante una base de datos vacía y la persistencia de la información mediante SQLite.

El resultado global fue de **100 % de pruebas aprobadas**, por lo que la aplicación cumple satisfactoriamente con los comportamientos funcionales evaluados en esta matriz.

## 7. Evidencias

Las capturas de pantalla que respaldan las pruebas se encuentran en la carpeta `docs/evidencias/`.

| Evidencia | Descripción |
|---|---|
| E1 | Inicialización de la base de datos y estado sin productos. |
| E2 | Formulario de registro y confirmación del guardado. |
| E3 | Listado de productos y consulta de información. |
| E4 | Comparación del producto antes y después de la actualización. |
| E5 | Confirmación de eliminación y resultado de la operación. |
| E6 | Mensajes de validación del formulario. |
| E7 | Persistencia de los registros después de cerrar y abrir la aplicación. |

**Nota:** Verifica que los nombres de los archivos de imágenes dentro de `docs/evidencias/` coincidan con las referencias E1–E7 utilizadas en esta matriz.