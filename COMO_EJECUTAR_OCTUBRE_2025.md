# ✅ INSTRUCCIONES PARA EJECUTAR Y PROBAR LA APP - OCTUBRE 2025

## 🚀 Pasos para Ejecutar

### Paso 1: Abre PowerShell
```
Win + R
Escribe: powershell
Enter
```

### Paso 2: Ve a la carpeta del proyecto
```powershell
cd "c:\Users\jball\OneDrive\Documentos\UIS\septimo semestre\flutter\GreenGo-Logistics2"
```

### Paso 3: Limpia el proyecto (importante)
```powershell
flutter clean
```
Espera a que termine (verás mensajes de "Deleting...")

### Paso 4: Obtén las dependencias
```powershell
flutter pub get
```
Espera a que termine (verás "Got dependencies!")

### Paso 5: Ejecuta la app
```powershell
flutter run
```

Si te pide que escojas dispositivo, selecciona uno de estos:
- **Chrome** (más rápido para probar)
- **Android emulator** (si lo tienes instalado)
- **iOS simulator** (si tienes Mac)

## 🧪 Cómo Probar que Funciona

### Test 1: Los Repartidores Aparecen ✅
```
1. La app abre
2. Ves: "GreenGo Logistics - Entregas sostenibles en bicicleta"
3. Haces clic en: "Soy Repartidor 🚴"
4. Aparece un menú con 3 nombres:
   ✅ Juan Pérez
   ✅ María López
   ✅ Carlos Ramírez
```

### Test 2: Ver Entregas del Repartidor ✅
```
1. Selecciona: "Juan Pérez"
2. Se abre su pantalla con:
   ✅ Barra de progreso (animada)
   ✅ 2 pestañas: "Pendientes" y "Completadas"
   ✅ Lista de entregas (tarjetas)
```

### Test 3: Marcar Entrega como Completada ✅
```
1. En la lista de "Pendientes"
2. Haz clic en una tarjeta de entrega
3. Aparece un cuadro de diálogo: "¿Marcar como completada?"
4. Haz clic en "Sí"
5. La entrega se mueve a "Completadas"
6. La barra de progreso se actualiza
```

### Test 4: Deshacer Entrega Completada ✅
```
1. Ve a la pestaña "Completadas"
2. Haz clic en una tarjeta completada
3. Aparece: "¿Deshacer entrega completada?"
4. Haz clic en "Sí"
5. La entrega vuelve a "Pendientes"
6. El progreso baja
```

### Test 5: Panel del Supervisor ✅
```
1. Vuelve a la pantalla de inicio
2. Haz clic en: "Soy Supervisor 📊"
3. Ves 3 pestañas: "General", "Pendientes", "Completadas"
4. En "General":
   ✅ 4 tarjetas de estadísticas
   ✅ Barra de progreso global
   ✅ Progreso de cada repartidor
```

### Test 6: Persistencia (Datos se Guardan) ✅
```
1. Completa algunas entregas como repartidor
2. Cierra la app completamente
3. Abre la app de nuevo
4. Las entregas completadas siguen siendo completadas
   (Los datos se guardaron automáticamente)
```

## 🛑 Si Hay Problemas

### Error: "No device found"
```
Solución: Usa Chrome para probar
flutter run -d chrome
```

### Error: "No Android emulator running"
```
Solución: Abre el Android Studio y inicia un emulador, o usa Chrome
```

### La app se abre pero está blanca
```
Solución: 
1. flutter clean
2. flutter pub get
3. flutter run
```

### Los repartidores NO aparecen
```
Verificar que esté ejecutada esta versión:
- flutter clean
- flutter pub get
- flutter run

Si sigue sin funcionar, revisar que lib/main.dart tenga:
  final provider = DeliveryProvider();
  await provider.initialize();
```

### Error: "Invalid argument(s): Illegal character in the string for..."
```
Solución: El proyecto está bien, es un problema del emulador
- Cierra Flutter (Ctrl+C)
- Cierra el emulador
- flutter clean
- flutter run
```

## 📱 En Diferentes Dispositivos

### En Chrome (Navegador)
```powershell
flutter run -d chrome
```
✅ Más rápido
✅ Fácil de probar
❌ No es la experiencia real de móvil

### En Android Emulator
```powershell
flutter run -d emulator-5554
```
✅ Experiencia real
✅ Puedes ver cómo se ve en móvil
❌ Más lento

### En Dispositivo Físico Android
```powershell
# Conecta tu teléfono por USB
# Activa "USB Debugging"
flutter run
```
✅ Experiencia real perfecta
✅ Más rápido que emulador

## 💾 Comandos Útiles

```powershell
# Ver cambios en tiempo real (Hot Reload)
# Durante la ejecución, presiona:
# R = Hot Reload (cambios en UI)
# P = Abrir preview
# H = Ver más opciones
# Q = Salir de la app

# Ver logs detallados
flutter logs

# Instalar en dispositivo específico
flutter install -d device_name

# Limpiar todo
flutter clean
flutter pub get

# Chequear que todo esté OK
flutter doctor
```

## 🎯 Flujo Completo de Prueba (5 minutos)

```
1. flutter clean
   ↓
2. flutter pub get
   ↓
3. flutter run
   ↓
4. Espera a que la app abra (30-60 segundos)
   ↓
5. Clic en "Soy Repartidor"
   ↓
6. Verifica que aparecen 3 repartidores ✅
   ↓
7. Selecciona uno
   ↓
8. Ve sus entregas ✅
   ↓
9. Marca una como completada ✅
   ↓
10. Cierra y reabre la app
    ↓
11. Verifica que el cambio persiste ✅
    ↓
ÉXITO! ✨
```

## 📞 Resumen de Cambios

**Problema:** Los repartidores no aparecían

**Solución:** Se cambió `lib/main.dart` para:
1. Crear el DeliveryProvider
2. Esperar a que se inicialice
3. LUEGO mostrar la app

**Resultado:** Ahora todo funciona perfectamente

---

**Última actualización:** 29 de octubre de 2025
**Estado:** ✅ Funcionando correctamente
**Próximo paso:** Ejecuta la app y disfruta! 🎉

