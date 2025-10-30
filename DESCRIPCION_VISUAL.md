# 🎬 Descripción Visual de las Pantallas

## 1. Pantalla de Inicio (RoleSelectionScreen)

```
┌─────────────────────────────────────┐
│     GreenGo Logistics               │ (AppBar verde)
├─────────────────────────────────────┤
│                                     │
│        ┌─────────────┐              │
│        │   🚲 Icon   │              │
│        └─────────────┘              │
│                                     │
│   GreenGo Logistics                 │
│   Entregas sostenibles              │
│   en bicicleta                      │
│                                     │
│  ┌──────────────────────────────┐   │
│  │  🚴 Soy Repartidor           │ → │
│  │                              │   │
│  │ Gestiona tus entregas del día│   │
│  │                    [Siguiente]→  │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │  📊 Soy Supervisor           │ → │
│  │                              │   │
│  │ Supervisa el progreso general│   │
│  │                    [Siguiente]→  │
│  └──────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## 2. Selección de Repartidor (BottomSheet)

```
┌─────────────────────────────────────┐
│                                     │
│       Selecciona tu nombre          │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 👤 Juan Pérez           [→]  │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 👤 María López          [→]  │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 👤 Carlos Ramírez       [→]  │   │
│  └──────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## 3. Pantalla del Repartidor (DeliveryPersonScreen)

```
┌─────────────────────────────────────┐
│  Entregas - Juan Pérez              │
├─────────────────────────────────────┤
│  [⚠ Pendientes] [✓ Completadas]     │
├─────────────────────────────────────┤
│                                     │
│  ┌─────────────────────────────┐    │
│  │ Mi Progreso                 │    │
│  │                             │    │
│  │ 1 de 3 entregas completadas│    │
│  │ [▓▓▒▒▒▒▒▒▒] 33%            │    │
│  └─────────────────────────────┘    │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 📦 Tienda Central       [PEND]   │
│  │ 📍 Cra 5 #10-20, Centro     │   │
│  │ 👤 Repartidor: Juan Pérez   │   │
│  │                    [TAP PARA ENTREGAR] │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 📦 Farmacia 24h         [PEND]   │
│  │ 📍 Cra 3 #15-40, Centro     │   │
│  │ 👤 Repartidor: Juan Pérez   │   │
│  │                    [TAP PARA ENTREGAR] │
│  └──────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## 4. Diálogo de Confirmación

```
┌─────────────────────────────────────┐
│   Confirmar Entrega                 │
├─────────────────────────────────────┤
│                                     │
│  ¿Marcar como entregado a           │
│  Tienda Central?                    │
│                                     │
│  ┌──────────┐        ┌──────────┐   │
│  │ Cancelar │        │ Confirmar│   │
│  └──────────┘        └──────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## 5. Pantalla del Repartidor - Completadas

```
┌─────────────────────────────────────┐
│  Entregas - María López             │
├─────────────────────────────────────┤
│  [Pendientes] [✓ Completadas]       │
├─────────────────────────────────────┤
│                                     │
│  ┌──────────────────────────────┐   │
│  │ ✅ Café Aroma            [✓]    │
│  │ 📍 Cra 7 #25-30, La Floresta │   │
│  │ 👤 Repartidor: María López   │   │
│  │ 🕐 Entregado: 14:30          │   │
│  │              [TAP PARA DESHACER] │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ ✅ Oficina Principal      [✓]    │
│  │ 📍 Cra 11 #45-60, Z. Empresarial│
│  │ 👤 Repartidor: María López   │   │
│  │ 🕐 Entregado: 15:15          │   │
│  │              [TAP PARA DESHACER] │
│  └──────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## 6. Pantalla del Supervisor - General

```
┌─────────────────────────────────────┐
│  Panel de Supervisor                │
├─────────────────────────────────────┤
│ [General] [Pendientes] [Completadas]│
├─────────────────────────────────────┤
│                                     │
│  ┌─────────────────────────────┐    │
│  │ Progreso General            │    │
│  │                             │    │
│  │ 4 de 8 entregas completadas│    │
│  │ [▓▓▓▓▒▒▒▒] 50%             │    │
│  └─────────────────────────────┘    │
│                                     │
│  ┌──────────────┬──────────────┐    │
│  │ Total        │ 8 entregas   │    │
│  │ 📦           │   📦         │    │
│  └──────────────┴──────────────┘    │
│  ┌──────────────┬──────────────┐    │
│  │ Completadas  │ 4 entregas   │    │
│  │ ✓            │   ✓          │    │
│  └──────────────┴──────────────┘    │
│  ┌──────────────┬──────────────┐    │
│  │ Pendientes   │ 4 entregas   │    │
│  │ ⚠            │   ⚠          │    │
│  └──────────────┴──────────────┘    │
│  ┌──────────────┬──────────────┐    │
│  │ Repartidores │ 3 personas   │    │
│  │ 👥           │   👥         │    │
│  └──────────────┴──────────────┘    │
│                                     │
│  Entregas por Repartidor:           │
│                                     │
│  👤 Juan Pérez                      │
│  ├─ 2 completadas / 1 pendiente    │
│  └─ [▓▓▒] 66%                       │
│                                     │
│  👤 María López                     │
│  ├─ 1 completada / 1 pendiente     │
│  └─ [▓▒] 50%                        │
│                                     │
│  👤 Carlos Ramírez                  │
│  ├─ 1 completada / 2 pendientes    │
│  └─ [▓▒▒] 33%                       │
│                                     │
└─────────────────────────────────────┘
```

---

## 7. Pantalla del Supervisor - Pendientes

```
┌─────────────────────────────────────┐
│  Panel de Supervisor                │
├─────────────────────────────────────┤
│ [General] [⚠ Pendientes] [Completadas]│
├─────────────────────────────────────┤
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 📦 Farmacia 24h         [PEND]   │
│  │ 📍 Cra 3 #15-40, Centro     │   │
│  │ 👤 Repartidor: Juan Pérez   │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 📦 Café Aroma          [PEND]    │
│  │ 📍 Cra 7 #25-30, La Floresta │   │
│  │ 👤 Repartidor: María López   │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 📦 Supermercado Fresh  [PEND]    │
│  │ 📍 Cra 15 #50-70, Suba      │   │
│  │ 👤 Repartidor: Juan Pérez   │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ 📦 Clínica Salud+      [PEND]    │
│  │ 📍 Cra 8 #30-45, Usaquén    │   │
│  │ 👤 Repartidor: Carlos Ramírez│   │
│  └──────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## 8. Pantalla del Supervisor - Completadas

```
┌─────────────────────────────────────┐
│  Panel de Supervisor                │
├─────────────────────────────────────┤
│ [General] [Pendientes] [✓ Completadas]│
├─────────────────────────────────────┤
│                                     │
│  ┌──────────────────────────────┐   │
│  │ ✅ Tienda Central         [✓]    │
│  │ 📍 Cra 5 #10-20, Centro     │   │
│  │ 👤 Repartidor: Juan Pérez   │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ ✅ Restaurante Verde      [✓]    │
│  │ 📍 Cra 9 #35-50, Chapinero  │   │
│  │ 👤 Repartidor: Carlos Ramírez│   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ ✅ Librería Planeta       [✓]    │
│  │ 📍 Cra 6 #20-25, La Candelaria│  │
│  │ 👤 Repartidor: Carlos Ramírez│   │
│  └──────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

---

## Esquema de Colores

```
🟢 Verde Primario (#2ECC71)
   - Fondo AppBar
   - Botones principales
   - Íconos completado
   - Progreso positivo

🟠 Naranja Secundario (#F39C12)
   - Alertas
   - Entregas pendientes
   - Progreso bajo

🤍 Gris Claro (#F8F9FA)
   - Fondo general
   - Superficie

⚫ Gris Oscuro (#2C3E50)
   - Texto principal

🔘 Gris Medio (#7F8C8D)
   - Texto secundario
```

---

## Elementos Interactivos

### Tarjeta de Entrega
- **Sin entregar**: Fondo blanco, ícono 📦, etiqueta naranja "Pendiente"
- **Entregada**: Borde verde, ícono ✅ verde, etiqueta verde "Entregado"
- **Acción al tap**: Escala 0.98 con animación suave

### Barra de Progreso
- Animación suave durante 1500ms
- Color dinámico: 🟠 < 50%, 🟢 50-80%, 🟢 > 80%
- Muestra porcentaje actualizado

### Botones
- Fondo verde primario
- Texto blanco
- Esquinas redondeadas (BorderRadius 12)
- Sombra sutil

### Tabs
- Indicador subrayado verde
- Transición suave entre contenido
- Íconos descriptivos

---

## Animaciones

### 1. DeliveryCard
```
Usuario toca:
  Estado normal (escala 1.0)
    ↓ [100ms]
  Presionado (escala 0.98)
    ↓ [300ms total]
  Libera
    ↓ [100ms]
  Estado normal (escala 1.0)
```

### 2. AnimatedProgressBar
```
Progreso cambia:
  Inicia desde valor anterior
    ↓ [1500ms]
  Anima suavemente al nuevo valor
    ↓ [Curves.easeInOutCubic]
  Finaliza en destino
```

### 3. Transiciones
- Navigator.push() → SlideTransition horizontal
- TabBar → Cambio inmediato + suave de contenido

---

## Responsive Design

### Teléfono (360-600 dp)
- Una columna
- Texto grande y legible
- Botones amplios

### Tablet (600-1200 dp)
- Posible dos columnas
- Márgenes aumentados
- Texto bien espaciado

### Desktop (1200+ dp)
- Layout adaptado
- Múltiples columnas posibles
- Máximo ancho limitado

---

## Estados de la Aplicación

```
INIT
 └─ RoleSelectionScreen
     ├─ [Repartidor seleccionado]
     │   └─ DeliveryPersonScreen
     │       ├─ TabBar: Pendientes
     │       │   └─ ListView entregas
     │       └─ TabBar: Completadas
     │           └─ ListView entregas
     └─ [Supervisor seleccionado]
         └─ SupervisorScreen
             ├─ TabBar: General
             │   └─ Estadísticas
             ├─ TabBar: Pendientes
             │   └─ ListView entregas
             └─ TabBar: Completadas
                 └─ ListView entregas
```

---

**Prototipo visual completo y funcional de GreenGo Logistics** 🎨
