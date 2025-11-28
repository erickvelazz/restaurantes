# Blueprint: Aplicación de Restaurante

## Descripción General

Esta aplicación mostrará una lista de restaurantes obtenidos de un archivo JSON local. Los usuarios podrán ver la lista de restaurantes y tocar en uno para ver más detalles.

## Estructura del Proyecto (Feature-First)

```
lib/
├── data/
│   ├── datasources/
│   │   └── restaurante_datasource.dart
│   └── models/
│       └── restaurante.dart
├── domain/
│   ├── entities/
│   │   └── restaurante.dart
│   └── repositories/
│       └── restaurante_repository.dart
├── presentation/
│   ├── screens/
│   │   ├── home_screen.dart
│   │   └── restaurante_detail_screen.dart
│   └── widgets/
│       └── restaurante_card.dart
└── main.dart
```

## Plan de Implementación

1.  **Configuración del Proyecto:**
    *   Añadir la dependencia de `google_fonts` para mejorar la tipografía.
    *   Declarar el archivo `datos.json` en los `assets` del `pubspec.yaml`.

2.  **Capa de Datos (Data):**
    *   Crear el modelo `Restaurante` en `lib/data/models/restaurante.dart` para mapear los datos del JSON.
    *   Implementar `RestauranteDataSource` en `lib/data/datasources/restaurante_datasource.dart` para leer y decodificar el archivo JSON.

3.  **Capa de Dominio (Domain):**
    *   Crear la entidad `Restaurante` en `lib/domain/entities/restaurante.dart`.
    *   Definir la interfaz del repositorio `RestauranteRepository` en `lib/domain/repositories/restaurante_repository.dart`.

4.  **Capa de Presentación (Presentation):**
    *   Diseñar `RestauranteCard` en `lib/presentation/widgets/restaurante_card.dart` para mostrar la información de cada restaurante en una tarjeta.
    *   Desarrollar `HomeScreen` en `lib/presentation/screens/home_screen.dart` que mostrará una lista de `RestauranteCard`.
    *   Crear `RestauranteDetailScreen` en `lib/presentation/screens/restaurante_detail_screen.dart` para mostrar la información detallada de un restaurante.

5.  **Archivo Principal y Navegación:**
    *   Configurar `main.dart` con un tema visual atractivo usando `ThemeData` y `google_fonts`.
    *   Implementar la navegación entre la `HomeScreen` y la `RestauranteDetailScreen`.
