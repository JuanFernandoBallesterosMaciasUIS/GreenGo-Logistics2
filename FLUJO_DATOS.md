# 🔄 Flujo de Datos y Lógica - GreenGo Logistics

## 📊 Diagrama de Flujo General

```
┌─────────────────────────────────────────────────────────────┐
│                      main.dart                              │
│  - Inicializa ChangeNotifierProvider<DeliveryProvider>      │
│  - Configura MaterialApp                                    │
│  - Aplica AppTheme                                          │
└─────────────────────┬───────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────┐
│            DeliveryProvider.initialize()                    │
│  - Lee SharedPreferences                                    │
│  - Si vacío → Carga datos de demostración                   │
│  - Carga 8 entregas (3 repartidores)                        │
└─────────────────────┬───────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────┐
│           RoleSelectionScreen (Inicio)                      │
│                                                             │
│  ┌─────────────────────┐      ┌──────────────────────┐     │
│  │ Repartidor          │      │ Supervisor           │     │
│  │ (DeliveryPerson)    │      │ (Panel General)      │     │
│  └─────────────────────┘      └──────────────────────┘     │
│           │                           │                    │
└───────────┼───────────────────────────┼────────────────────┘
            │                           │
            ▼                           ▼
    ┌──────────────┐          ┌─────────────────┐
    │ Seleccionar  │          │ SupervisorScreen│
    │ Repartidor   │          │                 │
    │ (BottomSheet)│          │ ┌─────────────┐ │
    └──────┬───────┘          │ │ General     │ │
           │                  │ │ Pendientes  │ │
           ▼                  │ │ Completadas │ │
    ┌──────────────────────┐  │ └─────────────┘ │
    │DeliveryPersonScreen  │  └─────────────────┘
    │                      │
    │ ┌────────────────┐   │
    │ │ Pendientes     │   │
    │ │ Completadas    │   │
    │ └────────────────┘   │
    │                      │
    └──────────────────────┘
```

---

## 🔄 Ciclo de Vida de una Entrega

### Estado: PENDIENTE → ENTREGADA

```
1. Usuario en DeliveryPersonScreen
   └─ Ve lista de entregas pendientes
   
2. Usuario toca DeliveryCard
   └─ ScaleTransition animación (0.98)
   
3. onTap callback se ejecuta
   └─ _showCompleteDialog(context, delivery, provider)
   
4. Diálogo de confirmación
   ┌─────────────────────────────┐
   │ ¿Confirmar entrega?         │
   │ [Cancelar] [Confirmar]      │
   └─────────────────────────────┘
   
5. Usuario toca "Confirmar"
   └─ provider.completeDelivery(delivery.id)
   
6. Provider actualiza:
   ┌──────────────────────────────┐
   │ deliveries[index]            │
   │  .isDelivered = true         │
   │  .deliveredAt = DateTime.now()
   └──────────────────────────────┘
   
7. Provider llama:
   └─ _saveDeliveries()
      └─ Guarda en SharedPreferences (JSON)
   
8. Provider notifica:
   └─ notifyListeners()
      └─ Consumer<DeliveryProvider> recibe evento
      
9. UI reconstruye:
   ├─ AnimatedProgressBar actualiza progreso
   ├─ Barra pasa de X% a (X+y)%
   ├─ Color progresa según valor
   ├─ Lista de pendientes actualiza
   └─ Entrega aparece en "Completadas"

10. SnackBar muestra:
    └─ "✓ Entrega completada" (verde)
```

---

## 🔙 Ciclo: ENTREGADA → PENDIENTE

```
1. Usuario en DeliveryPersonScreen
   └─ Pestaña "Completadas"
   
2. Usuario toca DeliveryCard entregada
   └─ ScaleTransition animación
   
3. onTap callback
   └─ _showUndoDialog(context, delivery, provider)
   
4. Diálogo de confirmación
   ┌──────────────────────────┐
   │ ¿Deshacer entrega?       │
   │ [Cancelar] [Deshacer]    │
   └──────────────────────────┘
   
5. Usuario toca "Deshacer"
   └─ provider.undoDelivery(delivery.id)
   
6. Provider actualiza:
   ├─ deliveries[index].isDelivered = false
   └─ deliveries[index].deliveredAt = null
   
7. Persiste cambios
   └─ _saveDeliveries() → SharedPreferences
   
8. notifyListeners()
   └─ UI se actualiza
   
9. Resultado:
   ├─ Progreso disminuye
   ├─ Entrega vuelve a "Pendientes"
   └─ Desaparece de "Completadas"
```

---

## 📈 Cálculo de Progreso

### DeliveryProvider Getters

```dart
// 1. Obtener entregas completadas
completedDeliveries = deliveries.where((d) => d.isDelivered).toList()

// 2. Contar
completed = completedDeliveries.length

// 3. Total
total = deliveries.length

// 4. Porcentaje
completionPercentage = (completed / total) * 100

// 5. AnimatedProgressBar recibe el porcentaje
// 6. Anima de valor anterior a nuevo valor (1500ms)
// 7. Color cambia según progreso:
//    - < 50%  = Naranja
//    - 50-80% = Verde
//    - > 80%  = Verde oscuro
```

### Ejemplo Real

```
Datos iniciales:
- Total: 8 entregas
- Completadas: 4
- Pendientes: 4
- Progreso: (4/8) * 100 = 50%

Usuario completa una entrega:
- Total: 8 entregas
- Completadas: 5
- Pendientes: 3
- Progreso: (5/8) * 100 = 62.5%

La barra anima de 50% → 62.5% en 1500ms
Color: Naranja → Verde
```

---

## 📊 Flujo de Datos - Supervisor

```
SupervisorScreen

    ↓
    
Consumer<DeliveryProvider>
│
├─ provider.deliveries (todas)
├─ provider.completedDeliveries (solo completadas)
├─ provider.pendingDeliveries (solo pendientes)
├─ provider.completionPercentage (0-100)
├─ provider.uniqueDeliveryPeople (lista de repartidores)
└─ provider.getDeliveriesByPerson(name) (entregas por persona)

    ↓
    
Pestaña 1: General
│
├─ AnimatedProgressBar(progreso: completionPercentage)
├─ StatisticsCard × 4:
│  ├─ Total entregas
│  ├─ Completadas
│  ├─ Pendientes
│  └─ Repartidores
└─ Para cada repartidor:
   ├─ Nombre
   ├─ Progreso individual
   ├─ Porcentaje
   └─ Barra de progreso

    ↓
    
Pestaña 2: Pendientes
│
└─ ListView(pendingDeliveries)
   └─ DeliveryCard × N

    ↓
    
Pestaña 3: Completadas
│
└─ ListView(completedDeliveries)
   └─ DeliveryCard × N
```

---

## 💾 Persistencia de Datos

### Flujo de Guardado

```
Estado en memoria (_deliveries: List<Delivery>)
       ↓
completeDelivery() o undoDelivery()
       ↓
Actualiza _deliveries[index]
       ↓
Llama _saveDeliveries()
       ↓
Convierte cada Delivery a Map
       ├─ id, clientName, address, etc.
       └─ isDelivered, deliveredAt
       ↓
Serializa List<Map> a JSON
       ↓
Guarda en SharedPreferences
       ├─ Key: 'deliveries'
       └─ Value: '[{...}, {...}]'
       ↓
notifyListeners()
       ↓
UI actualiza automáticamente
```

### Flujo de Carga

```
App inicia
    ↓
main.dart → context.read<DeliveryProvider>().initialize()
    ↓
_prefs = await SharedPreferences.getInstance()
    ↓
_loadDeliveries()
    ├─ Lee JSON desde SharedPreferences
    ├─ Parsea JSON a List<dynamic>
    ├─ Convierte cada item a Delivery
    └─ Carga en _deliveries
    ↓
if (_deliveries.isEmpty)
    ├─ _initializeWithDemoData()
    ├─ Crea 8 entregas de ejemplo
    └─ _saveDeliveries()
    ↓
UI se construye con datos
```

### Estructura JSON en SharedPreferences

```json
{
  "deliveries": [
    {
      "id": "1",
      "clientName": "Tienda Central",
      "address": "Cra 5 #10-20, Centro",
      "deliveryPerson": "Juan Pérez",
      "isDelivered": false,
      "createdAt": "2024-10-29T14:30:00.000Z",
      "deliveredAt": null
    },
    {
      "id": "2",
      "clientName": "Café Aroma",
      "address": "Cra 7 #25-30, La Floresta",
      "deliveryPerson": "María López",
      "isDelivered": true,
      "createdAt": "2024-10-29T13:30:00.000Z",
      "deliveredAt": "2024-10-29T14:00:00.000Z"
    }
  ]
}
```

---

## 🎬 Flujo de Interacción - Tap en Tarjeta

```
Usuario toca DeliveryCard

    ↓ [0ms]
    
GestureDetector detecta onTapDown
    ├─ _controller.forward()
    ├─ ScaleAnimation: 1.0 → 0.98
    └─ Anima en 300ms

    ↓ [~150ms]
    
Animación está en el medio
    └─ Card se ve presionada

    ↓ [~300ms]
    
GestureDetector detecta onTapUp
    ├─ _controller.reverse()
    ├─ Vuelve a 1.0
    └─ Ejecuta widget.onTap()

    ↓
    
Si es PENDIENTE (onTap → _showCompleteDialog):
    ├─ Muestra diálogo
    ├─ Usuario confirma
    └─ Llama provider.completeDelivery(id)
         └─ Actualiza estado
         └─ Guarda
         └─ notifyListeners()

    ↓
    
Si es COMPLETADA (onTap → _showUndoDialog):
    ├─ Muestra diálogo
    ├─ Usuario confirma
    └─ Llama provider.undoDelivery(id)
         └─ Actualiza estado
         └─ Guarda
         └─ notifyListeners()

    ↓
    
SnackBar muestra resultado
    └─ Auto-desaparece en 2s
```

---

## 🎨 Flujo de Tema

```
AppTheme.lightTheme (static)
│
├─ primaryColor: #2ECC71
├─ TextTheme
│  ├─ headlineMedium: 20px, bold
│  ├─ bodyMedium: 14px, regular
│  └─ ...
├─ AppBarTheme
│  ├─ backgroundColor: primaryGreen
│  ├─ foregroundColor: white
│  └─ ...
├─ ElevatedButtonTheme
│  ├─ backgroundColor: primaryGreen
│  └─ ...
└─ TabBarTheme
   ├─ labelColor: primaryGreen
   └─ ...

    ↓
    
MaterialApp
    ├─ theme: AppTheme.lightTheme
    └─ Aplica a todos los widgets

    ↓
    
Widgets acceden a tema:
    ├─ Theme.of(context).textTheme.headlineMedium
    ├─ Theme.of(context).primaryColor
    └─ AppTheme.primaryGreen (constante directa)
```

---

## 📱 Flujo de Navegación

```
RoleSelectionScreen (Inicio)

    ├─ Usuario toca "Repartidor"
    │   └─ showModalBottomSheet()
    │       ├─ Muestra lista de repartidores
    │       └─ Usuario selecciona uno
    │           └─ Navigator.push()
    │               └─ DeliveryPersonScreen
    │                   ├─ TabBar: Pendientes
    │                   ├─ TabBar: Completadas
    │                   └─ Botón atrás → RoleSelectionScreen
    │
    └─ Usuario toca "Supervisor"
        └─ Navigator.push()
            └─ SupervisorScreen
                ├─ TabBar: General
                ├─ TabBar: Pendientes
                ├─ TabBar: Completadas
                └─ Botón atrás → RoleSelectionScreen
```

---

## 🔐 Ciclo de Validación

### Al Cargar Entregas

```
try {
    final List<dynamic> decoded = jsonDecode(json);
    _deliveries = decoded
        .map((item) => Delivery.fromMap(item as Map<String, dynamic>))
        .toList();
} catch (e) {
    print('Error: $e');
    _deliveries = [];
}
```

### Al Guardar

```
final json = jsonEncode(
    _deliveries.map((d) => d.toMap()).toList()
);
await _prefs.setString('deliveries', json);
```

---

## 📊 Ejemplo Paso a Paso

### Escenario: Juan Pérez completa su segunda entrega

**Estado Inicial:**
```
Juan Pérez: 3 entregas (1 completada, 2 pendientes)
Progreso general: 4/8 = 50%
```

**Paso 1:** Juan abre su app
```
DeliveryPersonScreen → Tab "Pendientes"
├─ Ve 2 entregas pendientes
└─ Barra muestra 33% (1/3)
```

**Paso 2:** Juan toca la tarjeta "Farmacia 24h"
```
Card animación: 1.0 → 0.98 → 1.0
Dialog aparece
```

**Paso 3:** Juan confirma
```
provider.completeDelivery('3')

En DeliveryProvider:
├─ deliveries[2].isDelivered = true
├─ deliveries[2].deliveredAt = now()
├─ _saveDeliveries()
│  └─ Guarda en SharedPreferences
└─ notifyListeners()
   └─ Consumer<DeliveryProvider> recibe evento
```

**Paso 4:** UI se actualiza
```
AnimatedProgressBar recalcula:
├─ Juan ahora: 2/3 = 66%
├─ General: 5/8 = 62%
└─ Anima durante 1500ms

Lista de "Pendientes":
├─ Ahora muestra 1 sola entrega
└─ "Farmacia" desaparece

Al ir a "Completadas":
└─ "Farmacia" aparece con ✅
```

**Paso 5:** SnackBar confirma
```
"✓ Entrega completada" (verde, 2s)
```

**Paso 6:** Supervisora nota cambio
```
En SupervisorScreen:
├─ "General" → Progreso: 50% → 62%
├─ Tarjeta "Juan Pérez": 33% → 66%
└─ "Pendientes" lista actualizada
```

**Paso 7:** Juan cierra app
```
SharedPreferences guarda el estado
```

**Paso 8:** Juan reabre app
```
App inicia
DeliveryProvider._loadDeliveries()
├─ Lee JSON
├─ Reconstruye objetos Delivery
└─ Muestra estado guardado ✅
```

---

## 🎯 Diagrama de Dependencias

```
main.dart
  └─ ChangeNotifierProvider<DeliveryProvider>
       └─ DeliveryProvider
            ├─ Import: Delivery model
            ├─ Import: shared_preferences
            └─ Uso en screens

RoleSelectionScreen
  └─ Consumer<DeliveryProvider>
       └─ provider.uniqueDeliveryPeople

DeliveryPersonScreen
  └─ Consumer<DeliveryProvider>
       ├─ provider.getDeliveriesByPerson()
       └─ Uso de DeliveryCard widget

SupervisorScreen
  └─ Consumer<DeliveryProvider>
       ├─ provider.deliveries
       ├─ provider.completionPercentage
       ├─ Uso de AnimatedProgressBar widget
       └─ Uso de StatisticsCard widget

Widgets
  ├─ DeliveryCard (usa Delivery model)
  ├─ AnimatedProgressBar (solo UI)
  └─ StatisticsCard (solo UI)

Theme
  └─ app_theme.dart (importado por todos)
```

---

## ✅ Validaciones y Estados

### Validaciones Implícitas

```
1. Al cargar: ¿Tiene datos guardados?
   └─ Si → Carga | Si no → Demo data

2. Al completar: ¿Es una entrega pendiente?
   └─ Si → Marca completada | Si no → Error ignorado

3. Al deshacer: ¿Es una entrega completada?
   └─ Si → Marca pendiente | Si no → Error ignorado

4. Al serializar: ¿Es válido el JSON?
   └─ Si → Carga | Si no → catch(e) → datasets vacío
```

---

**Flujo de Datos Completo - GreenGo Logistics v1.0**
*Visualización del funcionamiento interno*
