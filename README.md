# Explorador de Personajes - Rick and Morty

Aplicación en Flutter que se conecta a la API pública de Rick and Morty para buscar personajes, filtrarlos por estado o especie, ver sus detalles y guardar favoritos en el dispositivo.

## Datos del proyecto
* **Estudiante:** Isaac Canales
* **GitHub:** [@capizisaac](https://github.com/capizisaac)
* **Materia:** Programación para Dispositivos Móviles (Programación IV)
* **Universidad:** Universidad ECOTEC
* **Docente:** Gregorio Cruz
* **Colaboradores:** *(Agregar aquí los usuarios de GitHub de tus 2 compañeros)*

## Capturas de pantalla

| Pantalla Principal (Lista y Búsqueda) | Detalle del Personaje | Filtro Avanzado |
| :---: | :---: | :---: |
| ![Pantalla principal](screenshots/home.png) | ![Detalle del personaje](screenshots/DETAIL.png) | ![Filtro avanzado](screenshots/filter.png) |

## Qué hace la aplicación
* **Lista de personajes:** Carga el catálogo desde `https://rickandmortyapi.com/api/character` usando `ListView.builder` con tarjetas personalizadas y soporte para recargar deslizando hacia abajo.
* **Búsqueda y filtro avanzado:** Permite buscar por nombre desde el inicio o abrir una pantalla dedicada para filtrar por estado (`Alive`, `Dead`, `Unknown`) y especie, validando que el texto tenga al menos 2 caracteres y solo contenga letras.
* **Pantalla de detalle:** Muestra imagen con animación `Hero`, género, origen, ubicación actual y cantidad de episodios.
* **Favoritos locales:** Guarda los IDs de los personajes favoritos con `shared_preferences` para que no se pierdan al cerrar la app.
* **Manejo de carga y errores:** Muestra un indicador de carga mientras responde la red y un botón de reintento si falla la conexión.

## Paquetes y herramientas
* Flutter y Dart
* `http` (peticiones REST y cliente simulado para pruebas)
* `shared_preferences` (almacenamiento local de favoritos)
* `flutter_test` (pruebas unitarias y de widgets)

## Cómo ejecutar el proyecto

### 1. Clonar, instalar dependencias y ejecutar
```bash
git clone [https://github.com/capizisaac/rick-and-morty-flutter.git](https://github.com/capizisaac/rick-and-morty-flutter.git)
cd rick-and-morty-flutter
flutter pub get
flutter run
flutter test 
