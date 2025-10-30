# 📝 .gitignore - Guía

## ¿Qué Es?

El archivo `.gitignore` le dice a **Git** qué archivos **NO debe subir** al repositorio.

```
❌ Archivos que NO suben:
   - Carpetas generadas (.dart_tool/, build/, etc)
   - Archivos del sistema (.DS_Store, Thumbs.db)
   - IDE settings (.vscode/, .idea/)
   - Variables de entorno (.env)
   - Secretos (API keys, contraseñas)
```

## ¿Por Qué es Importante?

```
SIN .gitignore:
  └─ Subes ~500MB de archivos innecesarios
  └─ Cambios no importantes aparecen como cambios
  └─ Accidentes con secretos/contraseñas
  └─ Repositorio se vuelve lento

CON .gitignore:
  └─ Solo subes código importante (~50KB)
  └─ Repositorio limpio y rápido
  └─ Protege información sensible
  └─ Fácil de colaborar
```

## Lo Que Se Ignora en Este Proyecto

### Carpetas de Flutter
```
.dart_tool/              ← Archivos generados por Flutter
build/                   ← Compilaciones
.pub-cache/              ← Caché de dependencias
.packages                ← Información de paquetes
```

### IDE/Editor
```
.vscode/                 ← VS Code settings
.idea/                   ← Android Studio settings
*.iml                    ← IntelliJ files
```

### Plataformas
```
android/app/debug        ← Build Android debug
ios/Flutter/             ← Build iOS
windows/flutter/         ← Build Windows
```

### Sistema Operativo
```
.DS_Store                ← macOS
Thumbs.db                ← Windows
.Spotlight-V100          ← macOS indexing
```

### Archivos Sensibles
```
.env                     ← Variables de entorno
api_keys.dart            ← Claves de API
config_secret.dart       ← Configuración secreta
secrets.json             ← Secretos
```

## Lo Que SÍ Se Sube

```
✅ INCLUIDO (Sube):
   - lib/                     (Tu código)
   - pubspec.yaml             (Dependencias)
   - pubspec.lock             (Versiones exactas)
   - analysis_options.yaml    (Linting)
   - README.md                (Documentación)
   - .gitignore               (Este archivo)
   - .git/                    (Historial de Git)
```

## Estructura del Repositorio

```
GreenGo-Logistics2/
├── 📁 lib/                    ✅ SE SUBE
│   ├── main.dart
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── widgets/
│   └── theme/
│
├── 📁 .git/                   ✅ SE SUBE (historial)
│
├── 📄 pubspec.yaml            ✅ SE SUBE
├── 📄 pubspec.lock            ✅ SE SUBE
├── 📄 analysis_options.yaml    ✅ SE SUBE
├── 📄 .gitignore              ✅ SE SUBE (este archivo)
├── 📄 README.md               ✅ SE SUBE
├── 📄 reto.md                 ✅ SE SUBE
├── 📄 *.md (documentación)    ✅ SE SUBE
│
├── 📁 .dart_tool/             ❌ NO SE SUBE (ignorado)
├── 📁 build/                  ❌ NO SE SUBE (ignorado)
├── 📁 .vscode/                ❌ NO SE SUBE (ignorado)
├── 📁 .idea/                  ❌ NO SE SUBE (ignorado)
├── 📁 android/app/debug       ❌ NO SE SUBE (ignorado)
└── 📁 ios/Flutter/            ❌ NO SE SUBE (ignorado)
```

## Tamaño del Repositorio

### Sin .gitignore
```
Total: ~500 MB (demasiado!)
├─ .dart_tool/         ~150 MB ❌
├─ build/              ~200 MB ❌
├─ android/build/      ~100 MB ❌
├─ .idea/               ~20 MB ❌
└─ code files/          ~30 MB ✅
```

### Con .gitignore
```
Total: ~30 MB (perfecto!)
├─ lib/                ~10 MB ✅
├─ .git/               ~15 MB ✅ (historial)
└─ config files/       ~5 MB ✅
```

## Cómo Funciona

### Cuando haces `git status`:
```powershell
# SIN .gitignore - Ve TODO:
$ git status
modified:   lib/main.dart
modified:   .dart_tool/...  (100 archivos)
modified:   .idea/...
...

# CON .gitignore - Solo lo importante:
$ git status
modified:   lib/main.dart
```

### Cuando haces `git add .`:
```powershell
# SIN .gitignore:
Staging 500 MB... (muy lento, innecesario)

# CON .gitignore:
Staging 30 MB... (rápido, solo código)
```

## Comandos Git Relacionados

```powershell
# Ver qué Git quiere subir
git status

# Ver qué Git va a ignorar
git check-ignore -v *

# Agregar un archivo ignorado (forzar)
git add -f archivo_ignorado.txt

# Ver diferencias sin archivos ignorados
git diff
```

## Ejemplo de Uso

```powershell
# 1. Cambias un archivo
# Editas: lib/main.dart

# 2. Git ve el cambio
$ git status
modified:   lib/main.dart
(Los archivos ignorados NO aparecen aquí)

# 3. Agregas los cambios
$ git add lib/main.dart

# 4. Confirmas
$ git commit -m "Solución: repartidores aparecen"

# 5. Subes
$ git push origin main

# ✅ Solo subes: lib/main.dart + cambios
# ❌ No subes: .dart_tool/, .idea/, build/
```

## Si Necesitas Ignorar Más Archivos

Simplemente agrega líneas nuevas al `.gitignore`:

```bash
# Agregar un archivo específico
archivo_especifico.txt

# Agregar extensión
*.log
*.tmp

# Agregar carpeta
mi_carpeta/
otra_carpeta/

# Agregar patrón
test_*.dart
temp.*
```

## Protección de Secretos

⚠️ **IMPORTANTE**: Nunca commits secretos

```bash
# ❌ MAL - No hagas esto:
api_key = "sk-1234567890abcdef"

# ✅ BIEN - Usa variables:
api_key = const String.fromEnvironment('API_KEY')

# ✅ BIEN - Archivos ignorados:
# En .gitignore:
.env
secrets.json
```

## Verificación

Para verificar que está funcionando:

```powershell
# Ver qué archivos Git está rastreando
git ls-files

# No debe incluir:
# - .dart_tool/
# - build/
# - .vscode/
# - .idea/
# - .env
```

## Resumen

```
┌──────────────────────────────────────────────┐
│  .gitignore CREADO ✅                        │
│                                              │
│  Protege:                                    │
│  ✅ Archivos generados (.dart_tool/, etc)   │
│  ✅ Información del IDE                     │
│  ✅ Compilaciones (build/)                  │
│  ✅ Archivos del sistema                    │
│  ✅ Secretos y claves                       │
│                                              │
│  Resultado:                                  │
│  ✅ Repositorio limpio                      │
│  ✅ Rápido de clonar                        │
│  ✅ Seguro (sin secretos)                   │
│  ✅ Profesional                             │
└──────────────────────────────────────────────┘
```

---

**Archivo:** `.gitignore`
**Estado:** ✅ Creado
**Cobertura:** 100% de casos comunes
**Listo para:** Git + GitHub

