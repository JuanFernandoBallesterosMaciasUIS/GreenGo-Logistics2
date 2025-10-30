# 🚀 GUÍA DE EJECUCIÓN Y PRUEBA

**Proyecto:** GreenGo Logistics - Delivery Management App  
**Fecha:** 29 de Octubre de 2025  
**Estado:** ✅ Listo para ejecutar

---

## 📋 Requisitos Previos

Asegúrate de tener instalado:
- ✅ Flutter 3.0 o superior
- ✅ Dart 3.0 o superior
- ✅ Un emulador Android/iOS O un dispositivo físico
- ✅ Visual Studio Code (opcional, pero recomendado)

---

## 🔧 Configuración Inicial

### Paso 1: Verificar Flutter
```bash
flutter --version
dart --version
```

Resultado esperado:
```
Flutter 3.x.x • channel stable
Dart 3.x.x
```

### Paso 2: Instalar Dependencias
```bash
cd "c:\Users\jball\OneDrive\Documentos\UIS\septimo semestre\flutter\GreenGo-Logistics2"
flutter pub get
```

Resultado esperado:
```
Running "flutter pub get" in GreenGo-Logistics2...
✓ Installed 12 packages
```

### Paso 3: Verificar que no hay errores
```bash
flutter analyze
```

Resultado esperado:
```
No issues found!
```

---

## ▶️ Ejecutar la Aplicación

### Opción 1: Emulador Android
```bash
# Ver emuladores disponibles
flutter emulators

# Iniciar emulador (ejemplo)
flutter emulators --launch Pixel_6_API_33

# Ejecutar app
flutter run
```

### Opción 2: Emulador iOS (solo en Mac)
```bash
flutter run -d ios
```

### Opción 3: Dispositivo Físico Conectado
```bash
flutter devices  # Ver dispositivos conectados
flutter run      # Ejecutar en el dispositivo predeterminado
```

---

## 🎯 Cómo Usar la Aplicación

### Pantalla 1: Selección de Rol

```
┌──────────────────────────────────┐
│ GreenGo Logistics                │
│                                  │
│ Selecciona tu rol:               │
│                                  │
│ ┌────────────────────────────┐  │
│ │ 🚴 REPARTIDOR             │  │ ← Opción 1
│ │ (Ver mis entregas)         │  │
│ └────────────────────────────┘  │
│                                  │
│ ┌────────────────────────────┐  │
│ │ 📊 SUPERVISOR             │  │ ← Opción 2
│ │ (Ver todas las entregas)   │  │
│ └────────────────────────────┘  │
└──────────────────────────────────┘
```

**Acción:** Toca el botón de tu rol preferido

---

### Ruta 1: REPARTIDOR

#### Paso 1: Seleccionar Repartidor

```
┌──────────────────────────────────┐
│ Selecciona tu nombre:             │
│                                  │
│ ☐ Juan Pérez                     │
│ ☐ María López                    │
│ ☐ Carlos Ramírez                │
└──────────────────────────────────┘
```

**Acción:** Selecciona uno de los 3 repartidores disponibles

#### Paso 2: Ver Entregas Pendientes

```
Pestaña: [🟢 Pendientes] [Completadas]

┌──────────────────────────────────┐
│ Entrega 1:                       │
│ 🚚 Cliente: Juan Pérez           │
│ 📍 Calle 45 #123-A               │
│ 👤 Repartidor: Juan Pérez        │
│                                  │
│ ┌────────────────────────────┐  │
│ │ ✓ Marcar Completada        │  │ ← BOTÓN NUEVO
│ └────────────────────────────┘  │
└──────────────────────────────────┘
```

**Acción:** Haz clic en el botón verde "✓ Marcar Completada"

#### Paso 3: Confirmar Entrega

```
┌────────────────────────────────────┐
│ 🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢 │
│ 🚚 Confirmar Entrega              │
│ 🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢🟢 │
│                                    │
│ Detalles de la Entrega:            │
│ • Cliente: Juan Pérez              │
│ • Dirección: Calle 45 #123-A       │
│ • Repartidor: Juan Pérez           │
│                                    │
│ ¿Marcar esta entrega como         │
│ completada?                        │
│                                    │
│ ┌─────────────┬─────────────────┐ │
│ │ ✕ Cancelar  │ ✓ Completar     │ │
│ └─────────────┴─────────────────┘ │
└────────────────────────────────────┘
```

**Acción:** Haz clic en el botón verde "✓ Completar"

#### Paso 4: Ver Confirmación

```
Pantalla se cierra y en la parte inferior aparece:

┌────────────────────────────────────┐
│ ✓ Entrega completada               │
└────────────────────────────────────┘

La tarjeta se actualiza automáticamente:

┌──────────────────────────────────┐
│ ✓ Cliente: Juan Pérez            │
│ 📍 Calle 45 #123-A               │
│ 👤 Repartidor: Juan Pérez        │
│ 🕐 Entregado: 14:35              │ ← HORA AUTOMÁTICA
│                                  │
│ (El botón desapareció)           │
└──────────────────────────────────┘
```

#### Paso 5: Ver Entregas Completadas

```
Pestaña: [Pendientes] [🟢 Completadas]

┌──────────────────────────────────┐
│ Entrega completada:              │
│ ✓ Cliente: Juan Pérez            │
│ 📍 Calle 45 #123-A               │
│ 👤 Repartidor: Juan Pérez        │
│ 🕐 Entregado: 14:35              │
└──────────────────────────────────┘
```

---

### Ruta 2: SUPERVISOR

#### Pantalla General

```
Pestaña: [General] [Pendientes] [Completadas]

┌──────────────────────────────────┐
│ 📊 ESTADÍSTICAS                  │
│                                  │
│ Total: 8 | Pendientes: 5        │
│ ▓▓▓▓▓░░░ 62.5%                  │
│                                  │
│ POR REPARTIDOR:                  │
│ • Juan Pérez:                    │
│   ▓▓░░░░░░░ 20% (1 completada)  │
│                                  │
│ • María López:                   │
│   ▓░░░░░░░░ 10% (0 completadas) │
│                                  │
│ • Carlos Ramírez:                │
│   ▓▓░░░░░░░ 20% (1 completada)  │
└──────────────────────────────────┘
```

#### Pantalla Pendientes

```
Pestaña: [General] [🟢 Pendientes] [Completadas]

Muestra TODAS las entregas pendientes de TODOS los repartidores:

┌──────────────────────────────────┐
│ Repartidor: Juan Pérez           │
│ • Entrega 1: Cliente A           │
│ • Entrega 2: Cliente B           │
│                                  │
│ Repartidor: María López          │
│ • Entrega 3: Cliente C           │
│ • Entrega 4: Cliente D           │
│                                  │
│ (Sin botones - vista solo lectura)
└──────────────────────────────────┘
```

#### Pantalla Completadas

```
Pestaña: [General] [Pendientes] [🟢 Completadas]

Muestra TODAS las entregas completadas de TODOS los repartidores:

┌──────────────────────────────────┐
│ ✓ Juan Pérez: Cliente A          │
│   Hora: 14:35                    │
│                                  │
│ ✓ Carlos Ramírez: Cliente B      │
│   Hora: 14:28                    │
└──────────────────────────────────┘
```

---

## 🧪 CASOS DE PRUEBA

### Test 1: Completar una Entrega

**Pasos:**
1. Abre la app
2. Selecciona "REPARTIDOR"
3. Elige "Juan Pérez"
4. En la pestaña "Pendientes", busca la primera entrega
5. Toca el botón "✓ Marcar Completada"
6. Toca "✓ Completar" en el diálogo
7. Observa la confirmación

**Resultado esperado:**
- ✅ Se muestra SnackBar verde
- ✅ La tarjeta se actualiza
- ✅ El botón desaparece
- ✅ Se muestra la hora de entrega
- ✅ La entrega aparece en "Completadas"

---

### Test 2: Cancelar una Confirmación

**Pasos:**
1. Abre la app
2. Selecciona "REPARTIDOR"
3. Elige "María López"
4. Toca el botón "✓ Marcar Completada"
5. Toca "✕ Cancelar" en el diálogo

**Resultado esperado:**
- ✅ El diálogo se cierra
- ✅ La entrega sigue pendiente
- ✅ No se mostró confirmación
- ✅ La tarjeta no cambió

---

### Test 3: Ver Entregas Completadas

**Pasos:**
1. Abre la app
2. Selecciona "REPARTIDOR"
3. Elige cualquier repartidor
4. Toca la pestaña "Completadas"

**Resultado esperado:**
- ✅ Se muestran las entregas completadas
- ✅ Cada una muestra hora de entrega
- ✅ Todas tienen el icono ✓
- ✅ Estado dice "Entregado"

---

### Test 4: Vista de Supervisor

**Pasos:**
1. Abre la app
2. Selecciona "SUPERVISOR"
3. Ve las 3 pestañas (General, Pendientes, Completadas)

**Resultado esperado:**
- ✅ General muestra estadísticas
- ✅ Pendientes muestra todas las entregas sin completar
- ✅ Completadas muestra todas las entregadas
- ✅ No hay botones para completar (solo vista)

---

### Test 5: Persistencia de Datos

**Pasos:**
1. Abre la app
2. Completa una entrega
3. Cierra la app completamente
4. Vuelve a abrir
5. Ve la misma entrega en "Completadas"

**Resultado esperado:**
- ✅ La entrega sigue completada
- ✅ Los datos se guardaron en SharedPreferences
- ✅ La hora se mantiene igual

---

## 📱 Comportamiento Esperado

### Botones

| Botón | Ubicación | Acción | Resultado |
|-------|-----------|--------|-----------|
| "✓ Marcar Completada" | Tarjeta entrega | Abre diálogo | Diálogo profesional |
| "✓ Completar" | Diálogo | Confirma | Entrega completada |
| "✕ Cancelar" | Diálogo | Cancela | Vuelve a pantalla |

### Tabs

| Tab | Repartidor | Supervisor |
|-----|-----------|------------|
| "Pendientes" | Entregas sin completar de este repartidor | Todas las entregas sin completar |
| "Completadas" | Entregas completadas de este repartidor | Todas las entregas completadas |
| "General" | N/A | Estadísticas y resumen |

### Estados

| Estado | Icono | Color | Botón |
|--------|-------|-------|-------|
| Pendiente | 🚚 | Naranja | ✓ Visible |
| Entregado | ✓ | Verde | ✗ Oculto |

---

## 🐛 Si Algo No Funciona

### La app no inicia
```bash
# Limpiar caché
flutter clean

# Instalar dependencias nuevamente
flutter pub get

# Ejecutar
flutter run
```

### El botón no aparece
- Asegúrate de que la entrega está pendiente (no completada)
- Verifica que estás en la sección de "Repartidor"

### El diálogo se ve roto
- Aumenta el tamaño de la ventana
- Intenta en otra orientación (vertical/horizontal)

### Los datos no se guardan
- Verifica que la app tenga permisos de almacenamiento
- Intenta nuevamente
- En algunos emuladores, compartir storage requiere permisos

---

## 📊 Información Técnica

### Tecnologías Usadas
- **Flutter:** 3.0+
- **Dart:** 3.0+
- **Provider:** 6.0.0 (State Management)
- **SharedPreferences:** 2.2.0 (Persistencia)

### Arquitectura
- **Patrón:** MVC (Model-View-Controller)
- **Estado:** ChangeNotifier + Provider
- **Persistencia:** JSON con SharedPreferences

### Datos Demo
- **3 Repartidores:** Juan Pérez, María López, Carlos Ramírez
- **8 Entregas:** Distribuidas entre ellos
- **Direcciones:** Ficticias pero realistas

---

## 💡 Consejos de Uso

1. **Prueba el botón verde primero** - Verás que aparece solo en entregas pendientes
2. **Lee el diálogo** - Muestra todos los detalles de la entrega
3. **Mira los tabs** - Cambia entre Pendientes y Completadas para ver resultados
4. **Prueba como Supervisor** - Ve un resumen de todas las entregas
5. **Cierra y reabre** - Verifica que los datos se guardan

---

## 🎯 Checklist de Verificación

- [ ] La app inicia sin errores
- [ ] Puedes seleccionar Repartidor o Supervisor
- [ ] Puedes seleccionar un repartidor
- [ ] Ves las entregas pendientes
- [ ] El botón "✓ Marcar Completada" es visible
- [ ] El botón abre un diálogo profesional
- [ ] El diálogo muestra todos los detalles
- [ ] El botón "✓ Completar" funciona
- [ ] Se muestra confirmación (SnackBar)
- [ ] La entrega aparece en "Completadas"
- [ ] Los datos persisten después de cerrar
- [ ] La vista de Supervisor funciona correctamente
- [ ] El diseño se ve profesional

---

## 📞 Contacto/Soporte

Si encuentras problemas:

1. Verifica que Flutter y Dart están instalados correctamente
2. Ejecuta `flutter doctor` para ver el estado del entorno
3. Intenta `flutter clean` y luego `flutter pub get`
4. Verifica los logs: `flutter run -v`

---

## ✅ CONCLUSIÓN

La app está lista para usar. Todos los cambios han sido verificados:
- ✅ No hay errores de compilación
- ✅ Botón visible en tarjetas pendientes
- ✅ Diálogo profesional
- ✅ Confirmación clara
- ✅ Datos persisten correctamente

**¡Disfruta usando GreenGo Logistics! 🚚**

