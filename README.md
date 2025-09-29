# NoCap App - Aplicación Flutter con Protección Contra Capturas de Pantalla

Una aplicación móvil sencilla desarrollada en Flutter que previene la captura de pantalla en todas sus vistas excepto la pantalla de login.

## Características

- ✅ **Pantalla de Login**: Permite capturas de pantalla (vista pública)
- 🔒 **Pantalla Principal**: Protegida contra capturas de pantalla
- 🔒 **Pantalla de Perfil**: Protegida contra capturas de pantalla
- 📱 **Interfaz sencilla y moderna**
- 🛡️ **Protección a nivel nativo de Android**

## Credenciales de Prueba

```
Usuario: admin
Contraseña: 123
```

## Instalación y Ejecución

1. **Instalar dependencias**:
   ```bash
   flutter pub get
   ```

2. **Ejecutar la aplicación**:
   ```bash
   flutter run
   ```

3. **Para Android**:
   ```bash
   flutter run --release
   ```

## Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── screens/                     # Pantallas de la aplicación
│   ├── login_screen.dart       # Pantalla de login (permite capturas)
│   ├── home_screen.dart        # Pantalla principal (protegida)
│   └── profile_screen.dart     # Pantalla de perfil (protegida)
└── services/                    # Servicios de la aplicación
    └── screen_protection_service.dart  # Servicio de protección de pantalla
```

## Funcionalidades Implementadas

### 1. Pantalla de Login
- Interfaz de login sencilla y atractiva
- Campos de usuario y contraseña
- Validación básica de credenciales
- **Permite capturas de pantalla** (vista pública)

### 2. Pantalla Principal
- Dashboard con información de bienvenida
- Indicador visual de protección activa
- Navegación a otras vistas
- **Protegida contra capturas de pantalla**

### 3. Pantalla de Perfil
- Información del usuario
- Opciones de configuración
- Centro de ayuda
- **Protegida contra capturas de pantalla**

## Protección Contra Capturas de Pantalla

La aplicación implementa protección a múltiples niveles:

### Nivel Flutter
- `SystemChrome.setEnabledSystemUIMode()` para ocultar elementos del sistema
- Gestión del ciclo de vida de la aplicación
- Widget `SecureScaffold` personalizado

### Nivel Nativo (Android)
- `WindowManager.LayoutParams.FLAG_SECURE` en MainActivity
- MethodChannel para comunicación Flutter-Android
- Protección automática en `onResume()`

## Configuración Técnica

### Dependencias Principales
- `flutter_secure_storage`: Para almacenamiento seguro
- `shared_preferences`: Para preferencias de usuario

### Configuración Android
- `MainActivity.kt` modificado con `FLAG_SECURE`
- `AndroidManifest.xml` configurado para orientación portrait
- MethodChannel para control de protección

## Limitaciones

- La protección solo funciona en Android (iOS tiene limitaciones)
- Las capturas de pantalla están bloqueadas a nivel del sistema operativo
- No previene grabación de pantalla en algunos dispositivos
- La protección se desactiva cuando la app está en segundo plano

## Desarrollo

### Agregar Nuevas Pantallas Protegidas

1. Crear el archivo de pantalla en `lib/screens/`
2. Importar `../main.dart` y `../services/screen_protection_service.dart`
3. Usar `SecureScaffold` como contenedor principal
4. Implementar `WidgetsBindingObserver` para gestión del ciclo de vida
5. Llamar `ScreenProtectionService.enableScreenProtection()` en `initState()`

### Ejemplo de Pantalla Protegida

```dart
class MiPantallaProtegida extends StatefulWidget {
  @override
  _MiPantallaProtegidaState createState() => _MiPantallaProtegidaState();
}

class _MiPantallaProtegidaState extends State<MiPantallaProtegida> 
    with WidgetsBindingObserver {
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ScreenProtectionService.enableScreenProtection();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SecureScaffold(
      secure: true,
      appBar: AppBar(title: Text('Mi Pantalla')),
      child: Container(/* tu contenido */),
    );
  }
}
```

## Notas de Seguridad

- Esta implementación es básica y no debe usarse para datos altamente sensibles
- Para aplicaciones bancarias o de alta seguridad, considerar soluciones más robustas
- La protección puede ser bypassed en dispositivos rooteados
- Siempre validar la seguridad en dispositivos reales

## Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.