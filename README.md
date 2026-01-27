# AppCal v1.0 - POS Calculation Engine

Este proyecto es un motor de cálculo diseñado bajo principios de **Clean Architecture**, preparado para ser integrado en sistemas de Punto de Venta (POS).

##Características Técnicas
- **Arquitectura Clean:** Separación estricta de capas (Domain, Presentation, Widgets).
- **Persistencia de Datos:** Implementación de `SharedPreferences` para recuperación de estado ante cierres inesperados (resiliencia de datos).
- **UI Reactiva:** Manejo de estados asíncronos y diseño responsivo para diferentes resoluciones.
- **Lógica Pura:** Motor matemático desacoplado de la interfaz de usuario.

## Stack Tecnológico
- Flutter / Dart
- SharedPreferences (Persistencia local)
- Git (Control de versiones evolutivo)
