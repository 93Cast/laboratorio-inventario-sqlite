# Inventario SQLite

Aplicación móvil desarrollada con Flutter y Dart que permite gestionar un inventario de productos mediante una base de datos local SQLite. El proyecto implementa operaciones CRUD, validaciones de formularios y persistencia de información.

## 1. Información general

| Campo | Información |
|---|---|
| Proyecto | Inventario SQLite |
| Estudiante | Carlos Daniel Castillo Sosa |
| Asignatura | Técnicas de Calidad de Software |
| Framework | Flutter |
| Lenguaje | Dart |
| Base de datos | SQLite |
| Plataforma | Android |
| Versión de Flutter | 3.47.5 |

## 2. Objetivo del proyecto

Desarrollar una aplicación móvil que permita administrar un inventario de productos utilizando una base de datos local SQLite, aplicando operaciones de creación, consulta, actualización y eliminación de registros, así como mecanismos de validación para garantizar la integridad de la información.

## 3. Descripción

Inventario SQLite es una aplicación móvil que permite registrar y administrar productos desde una interfaz sencilla e intuitiva.

La información se almacena localmente mediante SQLite, lo que permite conservar los registros incluso después de cerrar y volver a abrir la aplicación.

Cada producto contiene los siguientes atributos:

| Campo | Tipo de dato | Descripción |
|---|---|---|
| id | INTEGER | Identificador único autoincremental. |
| nombre | TEXT | Nombre del producto. |
| descripcion | TEXT | Descripción del producto. |
| precio | REAL | Precio del producto. |
| cantidad | INTEGER | Cantidad disponible en inventario. |

## 4. Tecnologías utilizadas

- **Flutter:** framework para el desarrollo de aplicaciones móviles.
- **Dart:** lenguaje de programación utilizado para implementar la aplicación.
- **SQLite:** sistema de gestión de bases de datos relacional local.
- **sqflite:** paquete de Flutter para la integración con SQLite.
- **Android Studio:** entorno de desarrollo y emulador Android.
- **Visual Studio Code:** editor de código fuente.

## 5. Funcionalidades

La aplicación implementa las siguientes funcionalidades:

### Gestión de productos (CRUD)

- **Crear:** registrar productos con nombre, descripción, precio y cantidad.
- **Leer:** visualizar el listado de productos registrados y consultar sus detalles.
- **Actualizar:** modificar la información de productos existentes.
- **Eliminar:** eliminar productos mediante un diálogo de confirmación.

### Validaciones

- El nombre del producto es obligatorio.
- El precio debe ser un valor numérico.
- El precio no puede ser negativo.
- La cantidad debe ser un número entero.
- La cantidad no puede ser negativa.
- La descripción es opcional.

### Persistencia de datos

Los registros se almacenan en una base de datos SQLite local denominada `inventario.db`, utilizando la tabla `productos`.

La información permanece disponible después de cerrar y volver a iniciar la aplicación.

## 6. Requisitos previos

Para ejecutar el proyecto se requiere:

- Flutter SDK instalado.
- Dart SDK compatible con la versión de Flutter.
- Android Studio o Visual Studio Code.
- Android SDK configurado.
- Un dispositivo Android físico o un emulador.
- Git instalado para clonar el repositorio.

## 7. Instalación y ejecución

### 7.1. Clonar el repositorio

```bash
git clone https://github.com/93Cast/laboratorio-inventario-sqlite.git
```

### 7.2. Ingresar al directorio

```bash
cd laboratorio-inventario-sqlite
```

### 7.3. Instalar dependencias

```bash
flutter pub get
```

### 7.4. Verificar el proyecto

```bash
flutter analyze
```

### 7.5. Ejecutar la aplicación

Con un dispositivo o emulador Android conectado:

```bash
flutter run
```

## 8. Estructura del proyecto

```text
lib/
├── main.dart
├── models/
│   └── producto.dart
├── database/
│   └── database_helper.dart
├── screens/
│   ├── lista_productos_screen.dart
│   └── formulario_producto_screen.dart
└── widgets/
    └── producto_card.dart

docs/
├── matriz_pruebas.md
└── evidencias/
    ├── E1_...
    ├── E2_...
    ├── E3_...
    ├── E4_...
    ├── E5_...
    ├── E6_...
    └── E7_...

test/
```

## 9. Base de datos

La aplicación utiliza SQLite para almacenar los productos de forma local.

La tabla `productos` cuenta con