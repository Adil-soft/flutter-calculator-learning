#AppCal v1.0 - POS Calculation Engine

[🇺🇸 Switch to English Version](#-english-version)

Este proyecto consiste en un motor de cálculo diseñado bajo principios de **Clean Architecture**, optimizado para su integración en sistemas de Punto de Venta (POS) industriales.

##Características Técnicas
- **Arquitectura Clean:** Separación estricta de capas (`domain`, `presentation`, `widgets`) para facilitar el mantenimiento y escalabilidad.
- **Persistencia de Datos:** Implementación de `SharedPreferences` para la recuperación automática de estado ante cierres inesperados (Resiliencia de datos).
- **Diseño Industrial:** UI responsiva mediante el uso de `FittedBox` y `LayoutBuilder` para adaptarse a terminales de escritorio.
- **Lógica Desacoplada:** Motor matemático independiente de la interfaz, permitiendo pruebas unitarias precisas.

## 🛠️ Stack Tecnológico
- **Flutter / Dart**
- **SharedPreferences** (Persistencia local)
- **Git** (Control de versiones evolutivo mediante micro-incrementos)

---

# 🇺🇸 English Version

[🇪🇸 Volver a la versión en Español](#appcal-v10---pos-calculation-engine)

This project is a calculation engine built under **Clean Architecture** principles, specifically engineered for integration into industrial Point of Sale (POS) systems.

## 🚀 Key Features
- **Clean Architecture:** Strict separation of concerns across `domain`, `presentation`, and `widgets` layers for high maintainability.
- **Data Persistence:** Integrated `SharedPreferences` for automatic state recovery after unexpected shutdowns (Data resiliency).
- **Industrial Design:** Responsive UI utilizing `FittedBox` and `LayoutBuilder` to ensure a consistent experience on desktop terminals.
- **Decoupled Logic:** Mathematical engine separated from the UI, ensuring the core logic is platform-independent.

## 🛠️ Tech Stack
- **Flutter / Dart**
- **SharedPreferences** (Local persistence)
- **Git** (Version control following an evolutionary micro-increment methodology)

## Folder Structure
- `lib/domain`: Pure business logic and calculation engine.
- `lib/presentation`: UI screens and state management.
- `lib/presentation/widgets`: Reusable UI components.

