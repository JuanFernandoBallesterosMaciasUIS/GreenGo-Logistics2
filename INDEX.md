# 📑 Índice de Archivo - Acceso Rápido

## 📚 Documentación

| Documento | Descripción | Leer cuando... |
|-----------|-------------|---|
| [RESUMEN_PROYECTO.md](RESUMEN_PROYECTO.md) | Resumen ejecutivo | Necesitas visión general rápida |
| [DOCUMENTACION.md](DOCUMENTACION.md) | Guía completa del proyecto | Quieres entender todo sobre la app |
| [INSTRUCCIONES_EJECUCIÓN.md](INSTRUCCIONES_EJECUCIÓN.md) | Cómo ejecutar la app | Necesitas ejecutar y probar |
| [ARQUITECTURA.md](ARQUITECTURA.md) | Diseño técnico detallado | Quieres entender el código |
| [ESPECIFICACION_TECNICA.md](ESPECIFICACION_TECNICA.md) | Requisitos y especificación | Necesitas detalles técnicos |
| [DESCRIPCION_VISUAL.md](DESCRIPCION_VISUAL.md) | Mockups de pantallas | Quieres ver cómo se ve visualmente |
| [INDEX.md](INDEX.md) | Este archivo | Necesitas navegación rápida |

---

## 💻 Código Fuente

### Punto de Entrada
```
lib/main.dart
└─ Inicializa la aplicación
└─ Configura Provider
└─ Establece tema global
```

### Modelos de Datos (`lib/models/`)
```
delivery.dart
├─ Clase: Delivery
├─ Métodos: toMap(), fromMap(), copyWith()
└─ Serialización JSON
```

### State Management (`lib/providers/`)
```
delivery_provider.dart
├─ Clase: DeliveryProvider extends ChangeNotifier
├─ Método: initialize() - Carga datos
├─ Método: completeDelivery(id) - Marca completada
├─ Método: undoDelivery(id) - Deshace
├─ Método: addDelivery() - Agrega nueva
├─ Getters: deliveries, pendingDeliveries, completedDeliveries
├─ Getter: completionPercentage
└─ Getter: uniqueDeliveryPeople
```

### Tema (`lib/theme/`)
```
app_theme.dart
├─ Constantes de color
└─ ThemeData lightTheme - Tema MaterialApp
```

### Pantallas (`lib/screens/`)
```
role_selection_screen.dart
├─ RoleSelectionScreen
├─ Selecciona: Repartidor o Supervisor
└─ Navegación a pantalla correspondiente

delivery_person_screen.dart
├─ DeliveryPersonScreen
├─ Tabs: Pendientes | Completadas
├─ Progress bar animada
└─ Lista de entregas por repartidor

supervisor_screen.dart
├─ SupervisorScreen
├─ Tabs: General | Pendientes | Completadas
├─ Estadísticas globales
├─ Progreso por repartidor
└─ Información centralizada
```

### Widgets Reutilizables (`lib/widgets/`)
```
delivery_card.dart
├─ DeliveryCard
├─ Muestra información de entrega
├─ Animación de escala al tap
└─ Estados: Pendiente/Entregado

progress_bar.dart
├─ AnimatedProgressBar
├─ Barra animada (1500ms)
├─ Colores dinámicos
└─ Muestra porcentaje

statistics_card.dart
├─ StatisticsCard
├─ Muestra estadísticas
├─ Personalizable
└─ Número + ícono + título
```

---

## 🔍 Búsqueda Rápida por Función

### ¿Dónde está...?

**La lista de entregas?**
- `lib/providers/delivery_provider.dart` → `_deliveries`
- `lib/models/delivery.dart` → Modelo Delivery

**El State Management?**
- `lib/providers/delivery_provider.dart` → DeliveryProvider
- `lib/main.dart` → `ChangeNotifierProvider`

**El diseño y colores?**
- `lib/theme/app_theme.dart` → AppTheme.dart

**La pantalla de repartidor?**
- `lib/screens/delivery_person_screen.dart`

**La pantalla de supervisor?**
- `lib/screens/supervisor_screen.dart`

**Las animaciones?**
- `lib/widgets/delivery_card.dart` → ScaleTransition
- `lib/widgets/progress_bar.dart` → AnimatedBuilder

**La persistencia de datos?**
- `lib/providers/delivery_provider.dart` → `_saveDeliveries()`, `_loadDeliveries()`

**El procesamiento de entregas?**
- `lib/providers/delivery_provider.dart` → `completeDelivery()`, `undoDelivery()`

---

## 🚀 Flujo de la Aplicación

```
1. Inicio
   └─ main.dart
      └─ ChangeNotifierProvider<DeliveryProvider>
         └─ DeliveryProvider.initialize()
            ├─ Carga desde SharedPreferences
            └─ Si vacío → Datos de demostración

2. Pantalla Inicial
   └─ RoleSelectionScreen
      ├─ Usuario selecciona "Repartidor"
      │  └─ BottomSheet selecciona nombre
      │     └─ DeliveryPersonScreen
      │
      └─ Usuario selecciona "Supervisor"
         └─ SupervisorScreen

3. Repartidor
   └─ DeliveryPersonScreen
      ├─ Tab "Pendientes"
      │  ├─ Consumer<DeliveryProvider>
      │  ├─ ListView de entregas
      │  ├─ DeliveryCard (tap para completar)
      │  └─ Confirmación → completeDelivery()
      │
      └─ Tab "Completadas"
         ├─ ListView de entregas completadas
         └─ DeliveryCard (tap para deshacer → undoDelivery())

4. Supervisor
   └─ SupervisorScreen
      ├─ Tab "General"
      │  ├─ Barra de progreso global
      │  ├─ Tarjetas de estadísticas
      │  └─ Progreso por repartidor
      │
      ├─ Tab "Pendientes"
      │  └─ ListView de todas las pendientes
      │
      └─ Tab "Completadas"
         └─ ListView de todas las completadas

5. Persistencia
   └─ Al cambiar estado
      ├─ Provider.completeDelivery()
      ├─ Actualiza _deliveries
      ├─ Llama _saveDeliveries()
      ├─ Guarda en SharedPreferences (JSON)
      └─ notifyListeners() → UI actualiza
```

---

## 📊 Estructura de Archivos

```
GreenGo-Logistics2/
├── 📄 pubspec.yaml                    # Dependencias
├── 📄 analysis_options.yaml           # Linting
│
├── 📁 lib/
│   ├── 📄 main.dart
│   │
│   ├── 📁 models/
│   │   └── 📄 delivery.dart
│   │
│   ├── 📁 providers/
│   │   └── 📄 delivery_provider.dart
│   │
│   ├── 📁 screens/
│   │   ├── 📄 role_selection_screen.dart
│   │   ├── 📄 delivery_person_screen.dart
│   │   └── 📄 supervisor_screen.dart
│   │
│   ├── 📁 widgets/
│   │   ├── 📄 delivery_card.dart
│   │   ├── 📄 progress_bar.dart
│   │   └── 📄 statistics_card.dart
│   │
│   ├── 📁 theme/
│   │   └── 📄 app_theme.dart
│   │
│   └── 📁 utils/
│       └── (para futuros helpers)
│
├── 📁 .dart_tool/                    # Flutter cache
├── 📁 .git/                          # Git repository
│
├── 📚 DOCUMENTACION.md               # Guía general
├── 📚 INSTRUCCIONES_EJECUCIÓN.md    # Cómo ejecutar
├── 📚 ARQUITECTURA.md                # Diseño técnico
├── 📚 ESPECIFICACION_TECNICA.md     # Requisitos
├── 📚 DESCRIPCION_VISUAL.md         # Mockups
├── 📚 RESUMEN_PROYECTO.md           # Resumen
└── 📚 INDEX.md                       # Este archivo
```

---

## 🎯 Puntos de Entrada Principales

### Ejecutar la App
```bash
flutter run
```

### Acceder a Base de Datos (Estado)
```dart
// En cualquier widget
Consumer<DeliveryProvider>(
  builder: (context, provider, _) {
    // Usar: provider.deliveries, provider.completedDeliveries, etc.
  },
)
```

### Realizar Acción
```dart
// Marcar como completada
context.read<DeliveryProvider>().completeDelivery(deliveryId);

// Deshacer
context.read<DeliveryProvider>().undoDelivery(deliveryId);
```

### Acceder a Tema
```dart
Theme.of(context).textTheme.headlineMedium
AppTheme.primaryGreen
```

---

## 🔧 Comandos Útiles

```powershell
# Limpiar proyecto
flutter clean

# Instalar dependencias
flutter pub get

# Ejecutar análisis
flutter analyze

# Ejecutar en diferentes plataformas
flutter run                    # Android
flutter run -d chrome        # Web
flutter run -d ios           # iOS

# Modo release (optimizado)
flutter run --release

# Debug en profundidad
flutter run --profile

# Ver widgets renderizados
flutter run --profile --profile-memory
```

---

## 📞 Navegación por Roles

### Repartidor
1. Ver entregas pendientes
2. Marcar como entregada
3. Ver progreso personal
4. Ver entregas completadas

### Supervisor
1. Ver estadísticas generales
2. Monitorear repartidores
3. Ver entregas pendientes
4. Ver entregas completadas

---

## ✅ Checklist de Inicio

Cuando abres el proyecto:

- [ ] `flutter pub get` - Instalar dependencias
- [ ] `flutter analyze` - Verificar linting
- [ ] `flutter run` - Ejecutar app
- [ ] Probar como Repartidor
- [ ] Probar como Supervisor
- [ ] Cerrar y reabrir (verificar persistencia)

---

## 🎓 Para Aprender Sobre...

**Flutter Basics**
- Ver `lib/main.dart`
- Ver `lib/screens/role_selection_screen.dart`

**Provider Pattern**
- Ver `lib/providers/delivery_provider.dart`
- Ver `lib/main.dart` (ChangeNotifierProvider)

**Widgets Personalizados**
- Ver `lib/widgets/delivery_card.dart`
- Ver `lib/widgets/progress_bar.dart`

**Animaciones**
- Ver `lib/widgets/delivery_card.dart` (ScaleTransition)
- Ver `lib/widgets/progress_bar.dart` (AnimatedBuilder)

**Persistencia**
- Ver `lib/providers/delivery_provider.dart` (_saveDeliveries, _loadDeliveries)

**Diseño UI**
- Ver `lib/theme/app_theme.dart`
- Ver `lib/screens/supervisor_screen.dart` (GridView, StatisticsCard)

---

## 🎁 Bonus: Tips de Desarrollo

### Hot Reload
Mientras la app está ejecutándose:
```
Presiona: R (en la consola)
```

### Hot Restart
```
Presiona: rs (en la consola)
```

### Salir
```
Presiona: q (en la consola)
```

### Abrir DevTools
```powershell
flutter pub global activate devtools
flutter devtools
```

---

## 📖 Recursos Externos

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design 3](https://material.io/design)
- [SharedPreferences](https://pub.dev/packages/shared_preferences)

---

## 🎯 Próximos Pasos (Opcional)

1. **Agregar tests unitarios**
   - `flutter test`

2. **Agregar tests de widgets**
   - `flutter test`

3. **Integrar Firebase**
   - Reemplacer SharedPreferences con Firestore

4. **Agregar mapas**
   - Integrar Google Maps API

5. **Autenticación**
   - Firebase Authentication

---

## 🏆 Estado General

✅ **Proyecto completamente implementado**
✅ **Listo para presentación**
✅ **Código de calidad profesional**
✅ **Documentación exhaustiva**

---

**Índice de Navegación - GreenGo Logistics v1.0**
*Última actualización: 29 de octubre de 2024*
