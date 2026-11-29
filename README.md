# SAFEWEB para iOS

Starter de aplicación nativa SwiftUI para iniciar el proyecto SAFEWEB.

> **Estado:** prototipo de interfaz. Este repositorio todavía NO bloquea sitios web ni aplicaciones. Las funciones de bloqueo requieren integrar y probar las API de Apple (FamilyControls, ManagedSettings y DeviceActivity), configurar los entitlements correspondientes y obtener la autorización de distribución de Apple.

## Requisitos

- Mac con una versión compatible de Xcode.
- Cuenta de Apple Developer para pruebas y distribución en dispositivos.
- iPhone con una versión de iOS compatible con las API elegidas.
- XcodeGen (opcional, para generar el proyecto Xcode desde `project.yml`).

## Abrir el proyecto

1. Instalar Xcode desde la Mac App Store.
2. Instalar XcodeGen (`brew install xcodegen`) si todavía no está instalado.
3. Desde esta carpeta ejecutar: `xcodegen generate`
4. Abrir `SAFEWEB.xcodeproj`.
5. En **Signing & Capabilities**, seleccionar tu Team y configurar un Bundle Identifier propio.
6. No habilitar capacidades de control parental hasta tener configurados los entitlements y la autorización de Apple.

## Estructura

- `Sources/SAFEWEB/SAFEWEBApp.swift`: punto de entrada.
- `Sources/SAFEWEB/ContentView.swift`: interfaz principal.
- `Sources/SAFEWEB/ProtectionViewModel.swift`: estado de demostración.
- `Sources/SAFEWEB/ProtectionManager.swift`: punto de integración futura con las API de Apple.
- `Resources/Info.plist`: configuración básica.
- `SAFEWEB.entitlements`: archivo inicial sin capacidades privilegiadas.

## Próximos pasos técnicos

1. Implementar autorización con `FamilyControls.AuthorizationCenter`.
2. Diseñar selección de aplicaciones y dominios con `FamilyActivityPicker`.
3. Aplicar restricciones mediante `ManagedSettingsStore`.
4. Incorporar programación/monitoreo con `DeviceActivity`.
5. Evaluar un filtro de red adicional solo si el caso de uso y las reglas de Apple lo permiten.
6. Probar escenarios de evasión, navegación privada, navegadores alternativos y límites de iOS.

## Privacidad

La interfaz inicial no recopila ni transmite datos. Antes de añadir analítica, cuentas o sincronización familiar, definir una política de privacidad y minimizar los datos tratados.
