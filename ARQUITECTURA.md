# 🏗️ Arquitectura y Estructura del Código

## Descripción General

GreenGo Logistics sigue una **arquitectura limpia y modular** basada en Flutter best practices:

```
Presentation Layer (Screens/Widgets)
         ↓
State Management Layer (Provider)
         ↓
Data Layer (Models)
         ↓
Theme/Utils Layer (Estilos, Utilidades)
```

## 📁 Estructura de Carpetas

### `lib/main.dart`
**Punto de entrada de la aplicación**

```dart
- Inicializa el DeliveryProvider
- Configura MaterialApp
- Aplica el tema personalizado
- Carga datos al iniciar
```

**Responsabilidades:**
- Setup de Provider
- Configuración global de la app
- Inicialización asíncrona

---

## 📋 Models (`lib/models/`)

### `delivery.dart`
**Modelo de datos para una entrega**

```dart
class Delivery {
  - id: String                    // Identificador único
  - clientName: String            // Nombre del cliente
  - address: String               // Dirección de entrega
  - deliveryPerson: String        // Repartidor asignado
  - isDelivered: bool             // Estado de entrega
  - createdAt: DateTime           // Fecha de creación
  - deliveredAt: DateTime?        // Fecha de entrega
}
```

**Métodos:**
- `toMap()` - Serialización a JSON
- `fromMap()` - Deserialización desde JSON
- `copyWith()` - Patrón inmutable

**Ventajas:**
- ✅ Datos tipados y seguros
- ✅ Fácil serialización
- ✅ Patrón copyWith = inmutabilidad

---

## 🔄 State Management (`lib/providers/`)

### `delivery_provider.dart`
**Gestor de estado global usando ChangeNotifier**

```dart
class DeliveryProvider extends ChangeNotifier {
  - _deliveries: List<Delivery>           // Datos locales
  - _prefs: SharedPreferences             // Almacenamiento persistente
}
```

**Getters (Computed Properties):**
```dart
- deliveries              // Todas las entregas
- pendingDeliveries       // Solo pendientes
- completedDeliveries     // Solo completadas
- completionPercentage    // Porcentaje (0-100)
- uniqueDeliveryPeople    // Lista de repartidores
```

**Métodos Públicos:**
```dart
+ initialize()                       // Carga datos al iniciar
+ completeDelivery(id)              // Marca como completada
+ undoDelivery(id)                  // Deshace completación
+ addDelivery(delivery)             // Agrega nueva entrega
+ getDeliveriesByPerson(name)       // Filtra por repartidor
```

**Métodos Privados:**
```dart
# _saveDeliveries()     // Guarda en SharedPreferences
# _loadDeliveries()     // Carga desde SharedPreferences
# _initializeWithDemoData()  // Carga datos de demostración
```

**Patrón Observer:**
- Al modificar datos, llama `notifyListeners()`
- Las pantallas se actualizan automáticamente (mediante Consumer)

---

## 🎨 Theme (`lib/theme/`)

### `app_theme.dart`
**Configuración centralizada de colores y estilos**

```dart
class AppTheme {
  // Colores
  - primaryGreen: #2ECC71       (Verde sostenible)
  - darkGreen: #27AE60          (Verde oscuro)
  - accentOrange: #F39C12       (Naranja alertas)
  - backgroundColor: #F8F9FA    (Gris claro)
  - successGreen: #27AE60       (Verde éxito)
  - errorRed: #E74C3C           (Rojo error)
  
  // Tema completo
  + lightTheme: ThemeData {
      - AppBar styling
      - Text themes
      - Button styling
      - Card themes
      - Tab bar styling
    }
}
```

**Ventajas:**
- ✅ Un único punto de configuración
- ✅ Fácil de cambiar colores globalmente
- ✅ Mantiene consistencia visual

---

## 🖼️ Widgets (`lib/widgets/`)

### `delivery_card.dart`
**Tarjeta interactiva para mostrar una entrega**

```dart
class DeliveryCard extends StatefulWidget {
  - delivery: Delivery           // Datos de entrega
  - onTap: VoidCallback          // Al presionar
  - onLongPress: VoidCallback?   // Al presionar largo
}
```

**Features:**
- ✅ Animación de escala (tap feedback)
- ✅ Ícono dinámico según estado
- ✅ Información completa visible
- ✅ Estado visual claro

---

### `progress_bar.dart`
**Barra de progreso animada**

```dart
class AnimatedProgressBar extends StatefulWidget {
  - progress: double            // 0 a 100
  - title: String               // Título
  - subtitle: String            // Subtítulo
}
```

**Features:**
- ✅ Animación suave (Curves.easeInOutCubic)
- ✅ Color dinámico según progreso
- ✅ Actualización en tiempo real
- ✅ Porcentaje mostrado

---

### `statistics_card.dart`
**Tarjeta de estadísticas**

```dart
class StatisticsCard extends StatelessWidget {
  - title: String              // Etiqueta
  - value: String              // Número a mostrar
  - icon: IconData             // Icono
  - backgroundColor: Color?    // Fondo personalizado
  - iconColor: Color?          // Color del icono
}
```

**Uso:**
- Mostrar números clave (total, completadas, pendientes)
- Personalizable por color
- Responsive

---

## 📱 Screens (`lib/screens/`)

### `role_selection_screen.dart`
**Pantalla de inicio - Selección de rol**

```
- Logo y descripción
- Dos opciones principales:
  1. Soy Repartidor → Selecciona nombre
  2. Soy Supervisor → Panel general
```

**Flujo:**
1. Usuario toca "Repartidor"
2. BottomSheet con lista de repartidores
3. Selecciona → Navega a DeliveryPersonScreen
4. Usuario toca "Supervisor" → Navega a SupervisorScreen

---

### `delivery_person_screen.dart`
**Pantalla del repartidor**

```
TabBar (2 pestañas):
├── Pendientes
│   ├── AnimatedProgressBar (progreso personal)
│   └── ListView de entregas pendientes
│       └── DeliveryCard (tap para completar)
│
└── Completadas
    └── ListView de entregas entregadas
        └── DeliveryCard (tap para deshacer)
```

**Interacciones:**
- Tap en tarjeta → Diálogo de confirmación
- Confirmar → Marca como entregada
- Actualización automática de barra de progreso

---

### `supervisor_screen.dart`
**Pantalla del supervisor**

```
TabBar (3 pestañas):
├── General
│   ├── AnimatedProgressBar (global)
│   ├── GridView de 4 estadísticas
│   └── Tarjetas de cada repartidor
│       ├── Nombre y progreso
│       └── Barra de progreso individual
│
├── Pendientes
│   └── ListView de todas las entregas pendientes
│
└── Completadas
    └── ListView de todas las entregas completadas
```

---

## 🔌 Patrón Provider

### Consumer Pattern
```dart
Consumer<DeliveryProvider>(
  builder: (context, provider, _) {
    // Acceder a datos
    final deliveries = provider.deliveries;
    
    // Construir UI
    return ListView(...);
  },
)
```

**Ventajas:**
- ✅ Rebuilds automáticos al cambiar datos
- ✅ Acceso limpio al estado
- ✅ No necesita setState manual

### Context.read() Pattern
```dart
// Acceder sin rebuilds (para acciones)
context.read<DeliveryProvider>().completeDelivery(id);
```

---

## 💾 Persistencia de Datos

### Flujo Guardado:
```
Usuario completa entrega
    ↓
Provider.completeDelivery()
    ↓
Actualiza _deliveries en memoria
    ↓
Llama _saveDeliveries()
    ↓
Guarda en SharedPreferences (JSON)
    ↓
notifyListeners() → UI actualiza
```

### Flujo Carga:
```
App inicia
    ↓
main.dart → initialize()
    ↓
DeliveryProvider._loadDeliveries()
    ↓
Lee JSON desde SharedPreferences
    ↓
Deserializa a List<Delivery>
    ↓
Si está vacío → _initializeWithDemoData()
```

---

## 🎬 Animaciones

### DeliveryCard
```dart
// Escala al presionar
ScaleTransition(scale: _scaleAnimation)
// 1.0 normal → 0.98 al presionar
```

### AnimatedProgressBar
```dart
// Animación suave de la barra
AnimatedBuilder(animation: _animation)
// Tween(0 → progress/100)
// Duration: 1500ms con Curves.easeInOutCubic
```

---

## 🎨 Colores y Temas

```
Verde (#2ECC71) = Estado exitoso / Completado
Naranja (#F39C12) = Alerta / Pendiente
Gris (#F8F9FA) = Fondo neutro
Blanco = Contenido
```

**Material Design 3:** Uso de `useMaterial3: true`

---

## 📦 Dependencias

```yaml
provider: ^6.0.0
  - State management
  - ChangeNotifier + Consumer

shared_preferences: ^2.2.0
  - Almacenamiento local
  - Key-value storage
  - Persistencia simple
```

---

## ✅ Checklist de Código Limpio

- ✅ Nombres descriptivos (camelCase para variables)
- ✅ PascalCase para clases
- ✅ Métodos pequeños y enfocados
- ✅ Documentación con comentarios
- ✅ Separación de concerns (Models, Providers, Screens)
- ✅ Reutilización de widgets
- ✅ Constantes en app_theme.dart
- ✅ Manejo de errores con try-catch
- ✅ Uso de const constructors donde es posible

---

## 🚀 Escalabilidad

### Futuros mejoras sin romper la estructura:

1. **Backend Integration**
   - Reemplazar SharedPreferences con API REST
   - Provider ya está preparado

2. **Autenticación**
   - Agregar LoginScreen
   - AuthProvider

3. **Notificaciones**
   - Firebase Cloud Messaging
   - Local notifications

4. **Mapas**
   - Integrar Google Maps
   - Mostrar rutas

5. **Base de Datos**
   - SQLite local
   - Cloud Firestore

---

## 📚 Recursos

- Flutter Docs: https://flutter.dev/docs
- Provider Package: https://pub.dev/packages/provider
- Material Design: https://material.io/design
- SharedPreferences: https://pub.dev/packages/shared_preferences

---

**Arquitectura diseñada para ser profesional, escalable y mantenible.** 🎯
