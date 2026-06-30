# Guía Turística Ecuador - Prueba 2
**Autor:** Tu Nombre Apellido  
**GitHub:** https://github.com/tu-usuario-github

## Descripción
Aplicación móvil Flutter que simula un sistema de guía turística del Ecuador con:
- Seguridad con Firebase Authentication
- Almacenamiento con Cloud Firestore
- Consumo de API REST de ciudades ecuatorianas

## Pantallas
1. **Welcome** – Bienvenida con accesos a Login y Registro
2. **Login** – Autenticación con Firebase Auth
3. **Registro** – Crear cuenta con correo y contraseña
4. **Gastronomía** – Guardar platillos típicos en Firestore
5. **Ciudades** – Lista de ciudades desde API, con detalle en Alert

## Configuración Firebase (IMPORTANTE)
1. Crear proyecto en https://console.firebase.google.com
2. Agregar app Android con package name: `com.evaluacion.guia_turistica_ecuador`
3. Descargar `google-services.json` y reemplazar `android/app/google-services.json`
4. Actualizar `FirebaseOptions` en `lib/main.dart` con tus credenciales reales
5. En Firebase Console: habilitar **Authentication > Email/Password**
6. En Firebase Console: crear base de datos **Firestore** en modo prueba

## API utilizada
- Ciudades Ecuador: https://jritsqmet.github.io/web-api/ciudades.json

## Ejecutar
```bash
flutter pub get
flutter run
```
