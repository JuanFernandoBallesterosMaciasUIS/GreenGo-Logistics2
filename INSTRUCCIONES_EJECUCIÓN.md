# 🚀 Guía de Ejecución - GreenGo Logistics

## Paso 1: Preparar el Entorno

### En Windows (PowerShell)

```powershell
# Navegar a la carpeta del proyecto
cd "c:\Users\jball\OneDrive\Documentos\UIS\septimo semestre\flutter\GreenGo-Logistics2"

# Actualizar Flutter (opcional pero recomendado)
flutter upgrade

# Instalar las dependencias
flutter pub get
```

## Paso 2: Verificar Instalación

```powershell
# Ver dispositivos disponibles
flutter devices

# Si no ves dispositivos, enciende un emulador Android o usa Chrome para web
```

## Paso 3: Ejecutar la App

### Opción A: En Emulador Android
```powershell
flutter run
```

### Opción B: En el Navegador (Web)
```powershell
flutter run -d chrome
```

### Opción C: En Dispositivo Físico (conectado por USB)
```powershell
flutter run
```

## Paso 4: Navegar por la Aplicación

### 🚴 Como Repartidor:

1. En la pantalla inicial, tap en **"Soy Repartidor 🚴"**
2. Selecciona tu nombre (Juan Pérez, María López o Carlos Ramírez)
3. Verás tu lista de entregas pendientes
4. **Tap en cualquier tarjeta** para marcar como entregada
5. Confirma en el diálogo que aparece
6. Ve a la pestaña "Completadas" para ver entregas terminadas

**Acciones disponibles:**
- ✅ Marcar entrega: Tap en la tarjeta
- 🔄 Deshacer: Tap en una entrega completada
- 📊 Ver progreso: Barra de progreso animada

### 📊 Como Supervisor:

1. En la pantalla inicial, tap en **"Soy Supervisor 📊"**
2. Verás el panel completo con:
   - **Pestaña General**: Estadísticas globales y por repartidor
   - **Pestaña Pendientes**: Todas las entregas sin completar
   - **Pestaña Completadas**: Todas las entregas finalizadas

**Información disponible:**
- Total de entregas
- Entregas completadas/pendientes
- Número de repartidores
- Progreso individual de cada repartidor
- Porcentaje de completación

## 🔧 Troubleshooting

### Error: "Target of URI doesn't exist"
**Solución:**
```powershell
flutter clean
flutter pub get
flutter run
```

### Error: "No connected devices"
**Solución:**
- Abre Android Studio → Device Manager
- Crea un emulador virtual
- O conecta un dispositivo físico por USB y activa depuración USB

### Error: "Gradle build failed"
**Solución:**
```powershell
flutter clean
flutter pub get
flutter run
```

### La app se ve rara o lenta
**Solución:**
```powershell
# Ejecutar en modo release (más optimizado)
flutter run --release
```

## 📱 Dispositivos Recomendados

- **Emulador**: Pixel 4 o Pixel 5 (Android 12+)
- **Navegador**: Chrome en Windows
- **Físico**: Android 8+ o iOS 12+

## 🎯 Funcionalidades a Probar

1. **Marcar entrega como completada**
   - Repartidor → Tap en tarjeta pendiente → Confirmar

2. **Ver progreso actualizado**
   - Barra de progreso se actualiza en tiempo real

3. **Cambiar entre tabs**
   - Repartidor: Pendientes/Completadas
   - Supervisor: General/Pendientes/Completadas

4. **Volver a seleccionar rol**
   - Android: Botón atrás
   - iOS: Gesto de atrás

5. **Persistencia de datos**
   - Marca una entrega como completada
   - Cierra la app
   - Reabre la app
   - El cambio persiste ✅

## 📊 Datos de Prueba Incluidos

**3 Repartidores:**
- Juan Pérez (3 entregas)
- María López (2 entregas)
- Carlos Ramírez (3 entregas)

**Total: 8 entregas**
- 4 completadas inicialmente
- 4 pendientes inicialmente

## 💡 Tips

- **Animaciones suaves**: Diseño responsive y transiciones
- **Colores significativos**: Verde = completado, Naranja = pendiente
- **Información clara**: Cada elemento tiene su propósito
- **Fácil de usar**: Interfaz intuitiva sin aprendizaje previo

## 🔄 Ciclo de Desarrollo

Mientras desarrollas, puedes usar:

```powershell
# Hot Reload (más rápido)
# Presiona 'R' en la consola después de hacer cambios

# Hot Restart (recarga completa)
# Presiona 'rs' en la consola

# Salir del modo debug
# Presiona 'q' en la consola
```

## 📝 Notas Importantes

✅ **La app está lista para presentar**
✅ **No requiere internet**
✅ **Los datos se guardan automáticamente**
✅ **Funciona offline**

---

**¡Disfruta probando GreenGo Logistics! 🌱**
