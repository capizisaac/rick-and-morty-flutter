# Explorador de Personajes - Rick and Morty

Aplicación en Flutter que se conecta a la API pública de Rick and Morty para buscar personajes, filtrarlos por estado o especie, ver sus detalles y guardar favoritos en el dispositivo.

## Datos del proyecto
* **Estudiante:** Isaac Canales
* **GitHub:** [@capizisaac](https://github.com/capizisaac)
* **Materia:** Programación para Dispositivos Móviles (Programación IV)
* **Universidad:** Universidad ECOTEC
* **Docente:** Gregorio Cruz
* **Colaboradores:** @mmalesecotec **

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
```

### 2. Ejecutar pruebas automatizadas
```bash
flutter test
```

### 3. Flujo para colaboradores (Pull Requests)
```bash
git checkout -b feature/tu-usuario-mejora
# Realizar cambios y commits en español (feat:, fix:, refactor:, docs:)
git push -u origin feature/tu-usuario-mejora
```

## Investigación aplicada: Pruebas automatizadas
* **Problema que resuelve:** Permite comprobar de forma automática que la conversión de JSON, las respuestas de la API y los widgets funcionen bien sin depender de internet ni revisar todo manualmente cada vez que se cambia código.
* **Cómo se configuró:** Se usó `flutter_test` (que ya viene en Flutter) junto con `MockClient` del paquete `http/testing.dart`. Para poder probar el servicio sin internet, se modificó `ApiService` para recibir un `http.Client` opcional en el constructor, y se agregó comparación por valor (`==` y `hashCode`) en el modelo `Character`.
* **Ejemplo de prueba unitaria:**
```dart
final mockClient = MockClient((request) async {
  return http.Response('{"error": "There is nothing here"}', 404);
});

final service = ApiService(client: mockClient);
final characters = await service.fetchCharacters(query: 'PersonajeInexistente');
expect(characters, isEmpty);
```
* **Qué hace el ejemplo:** Simula una respuesta `404` cuando no existen coincidencias en la búsqueda y verifica que `fetchCharacters` devuelva una lista vacía sin lanzar errores.
* **Dificultades encontradas y soluciones:**
  * **Aislamiento de red en pruebas:** Al principio `ApiService` llamaba directamente a `http.get`, así que no se podía probar sin conexión. Se solucionó pasando el `http.Client` por parámetro y eliminando el `widget_test.dart` inicial que venía roto.
  * **Permiso de red en Android Release:** Al instalar el `app-release.apk` en un teléfono físico, Android bloqueaba las peticiones HTTP porque Flutter solo agrega el permiso automáticamente en modo *debug*. Se resolvió añadiendo `<uses-permission android:name="android.permission.INTERNET"/>` en `android/app/src/main/AndroidManifest.xml`.
* **Fuentes consultadas:**
  1. Documentación oficial de Flutter — *Testing Flutter apps*: https://docs.flutter.dev/testing/overview
  2. Documentación oficial de Flutter — *An introduction to widget testing*: https://docs.flutter.dev/cookbook/testing/widget/introduction
  3. Documentación de Dart / pub.dev — *MockClient class (package:http)*: https://pub.dev/documentation/http/latest/testing/MockClient-class.html

## Colaboración y Revisión Cruzada

* **Pull Requests recibidos en este repositorio:** Sin contribuciones externas registradas hasta la fecha de entrega.
* **Contribución enviada:** [PR #5 en ProgramacionIV-Integrador1](https://github.com/mmalesecotec/ProgramacionIV-Integrador1/pull/5) (`@mmalesecotec`) — Compactación del menú de categorías con scroll dinámico y corrección de referencias en `HomeScreen`.

## Uso de Inteligencia Artificial
* **Herramienta:** Google Gemini.
* **Para qué se usó:** Apoyo para organizar las carpetas del proyecto, resolver errores de diseño responsivo en pantalla de detalle, plantear los casos de prueba con `MockClient`, diagnosticar el permiso de red en Android y revisar la redacción de este documento.
* **Qué se modificó:** Se ajustaron los nombres de archivos y métodos propios (`caracter.dart`, `api_services.dart`), se configuró el permiso en `AndroidManifest.xml`, se probó cada pantalla en dispositivo real y se validaron las pruebas con `flutter test`.

## Enlaces de entrega
* **Repositorio:** https://github.com/capizisaac/rick-and-morty-flutter
* **APK (Release):** https://github.com/capizisaac/rick-and-morty-flutter/releases/tag/v1.0.0