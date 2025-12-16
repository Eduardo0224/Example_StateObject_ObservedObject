# Ejemplo: @StateObject vs @ObservedObject en SwiftUI

## 📚 Descripción del Proyecto

Este proyecto educativo demuestra la **diferencia crítica** entre `@StateObject` y `@ObservedObject` en SwiftUI, dos property wrappers con propósitos fundamentalmente distintos en la gestión del ciclo de vida de objetos observables.

### ⚠️ El Problema Técnico

No deberíamos usar `@ObservedObject` para **crear** nuevas instancias de objetos observables dentro de una vista. Cuando SwiftUI reconstruye el struct de la vista durante un re-render, ejecuta nuevamente la inicialización `ViewModel()`, lo que causa:

- **Pérdida de datos**: El estado acumulado se resetea cada vez que la vista padre se redibuja
- **Asignaciones repetidas en heap**: Creación constante de nuevas instancias afecta el rendimiento
- **Ciclo de vida incorrecto**: El objeto no persiste a través de los redibujados de la vista

**Contexto histórico**: Apple introdujo `@StateObject` en iOS 14 (WWDC 2020) específicamente para resolver este anti-patrón. Antes solo existía `@ObservedObject`, pero su uso para crear instancias causaba estos bugs.

### ✅ La Regla de Oro

```
┌─────────────────────────────────────────────────────────┐
│  QUIEN CREA LA INSTANCIA → usa @StateObject            │
│  QUIEN RECIBE LA INSTANCIA → usa @ObservedObject       │
└─────────────────────────────────────────────────────────┘
```

- **`@StateObject`**: Crear y poseer - la vista es propietaria del ciclo de vida del objeto
- **`@ObservedObject`**: Recibir y observar - la vista solo observa un objeto existente

## 🎯 Características del Proyecto

- ✅ Demostración interactiva del bug con `@ObservedObject`
- ✅ Demostración del comportamiento correcto con `@StateObject`
- ✅ Comparación lado a lado de ambos enfoques
- ✅ Ejemplos de cómo pasar datos correctamente con `@Binding`
- ✅ Seguimiento visual de instancias mediante `objectId`
- ✅ Logs de consola para observar creación/destrucción de instancias

## 📱 Demostraciones en Video

<table style="width: 100%; table-layout: fixed;">
  <tr>
    <th>❌ Incorrecto</th>
    <th>✅ Correcto</th>
    <th>Comparación</th>
    <th>Con Bindings</th>
  </tr>
  <tr>
    <td>
      <video src="https://github.com/user-attachments/assets/d94bf766-aa59-4fc2-8a33-ab15f9b31e64">
      </video>
      <br/>
      <small>Usando @ObservedObject para crear instancias - El ID cambia en cada re-render</small>
    </td>
    <td>
      <video src="https://github.com/user-attachments/assets/e5e1389f-e3a3-4384-8fa2-21b4abeaa6cf">
      </video>
      <br/>
      <small>Usando @StateObject para crear instancias - El ID permanece constante</small>
    </td>
    <td>
      <video src="https://github.com/user-attachments/assets/8656b0b7-dee6-49a5-9dcc-d0a399d80e78">
      </video>
      <br/>
      <small>Vista lado a lado de ambos comportamientos</small>
    </td>
    <td>
      <video src="https://github.com/user-attachments/assets/5f32dc42-8730-49ae-9670-90a66411d5e9">
      </video>
      <br/>
      <small>Patrones correctos para pasar datos a vistas hijas</small>
    </td>
  </tr>
</table>

## 🚀 Cómo Ejecutar

### Requisitos
- Xcode 15.0 o superior
- iOS 17.0 o superior (o macOS 14.0 para Mac)

### Pasos
1. Clona el repositorio
   ```bash
   git clone https://github.com/Eduardo0224/Example_StateObject_ObservedObject
   cd Example_StateObject_ObservedObject
   ```

2. Abre el proyecto en Xcode
   ```bash
   open Example_StateObject_ObservedObject.xcodeproj
   ```

3. Selecciona un simulador o dispositivo

4. Presiona `Cmd + R` para ejecutar

## 🧪 Cómo Probar

### Tab "❌ Incorrecto"
1. Incrementa el contador del hijo varias veces
2. Presiona el botón "Actualizar Padre"
3. **Observa**: El Instance ID cambia y el contador se resetea a 0
4. **Consola**: Verás múltiples mensajes de "ViewModel created" y "ViewModel destroyed"

### Tab "✅ Correcto"
1. Incrementa el contador del hijo varias veces
2. Presiona el botón "Actualizar Padre"
3. **Observa**: El Instance ID permanece igual y el contador se mantiene
4. **Consola**: Solo verás un mensaje de "ViewModel created" al inicio

### Tab "Comparación"
- Permite ver ambos comportamientos simultáneamente lado a lado
- Perfecto para entender visualmente la diferencia

### Tab "Con Bindings"
- Demuestra patrones correctos para pasar datos
- Muestra cuándo usar `@Binding`, valores simples, o `@ObservedObject`

## 📖 Conceptos Fundamentales

### La Diferencia No Es La Reactividad

**Concepto crucial**: Tanto `@StateObject` como `@ObservedObject` observan cambios en propiedades `@Published` con la misma eficiencia. La diferencia está en **la gestión del ciclo de vida**, no en la capacidad de observar cambios.

```swift
// Ambos property wrappers observan cambios igualmente
@StateObject private var viewModel = ViewModel()      // ✅ Observa cambios
@ObservedObject var viewModel: ViewModel              // ✅ Observa cambios
```

**Lo que los diferencia:**
- `@StateObject`: Crea la instancia **una sola vez** y la mantiene viva a través de todos los re-renders
- `@ObservedObject`: No gestiona el ciclo de vida - si creas aquí la instancia, se recrea en cada re-render

### ¿Cuándo usar @StateObject?

```swift
struct ParentView: View {
    @StateObject private var viewModel = ViewModel()  // ✅ Crea y posee

    var body: some View {
        ChildView(viewModel: viewModel)
    }
}
```

**Usa `@StateObject` siempre que:**
- La vista crea una nueva instancia de `ObservableObject`
- La vista es propietaria y responsable del ciclo de vida del objeto
- Quieres que la instancia persista independientemente de los re-renders
- Es tu "source of truth" (fuente de verdad) local

**Casos de uso válidos:**
- Crear y usar solo localmente (sin pasar a ninguna vista hija)
- Crear y pasar a vistas hijas (directamente o por parámetro)
- Crear y compartir vía `@EnvironmentObject`

### ¿Cuándo usar @ObservedObject?

```swift
struct ChildView: View {
    @ObservedObject var viewModel: ViewModel  // ✅ Recibe del padre

    var body: some View {
        Text("\(viewModel.counter)")
    }
}
```

**Usa `@ObservedObject` únicamente cuando:**
- La vista **recibe** una instancia existente como parámetro
- Otra vista ya creó el objeto con `@StateObject`
- Solo necesitas observar cambios, no gestionar el ciclo de vida

### ⚠️ Patrón Incorrecto

```swift
struct ChildView: View {
    @ObservedObject var viewModel = ViewModel()  // ❌ INCORRECTO

    var body: some View {
        Text("\(viewModel.counter)")
    }
}
```

**Consecuencias técnicas:**
1. **Reinstanciación**: Cada re-render del padre ejecuta `ViewModel()` nuevamente
2. **Pérdida de estado**: El contador y todos los datos se resetean a valores iniciales
3. **Heap allocations repetidas**: Impacto negativo en rendimiento
4. **Instancias huérfanas**: Posibles fugas de memoria si el objeto mantiene referencias

**Según Apple (WWDC 2020):**
> "There's actually a bug lurking here... you're going to create a new copy of the object every time... It causes data loss because the object is reset every time."

### Pasar Datos a Vistas Hijas

La decisión de qué pasar es **independiente** de usar `@StateObject` para crear:

```swift
struct ParentView: View {
    @StateObject private var viewModel = ViewModel()  // ✅ Siempre @StateObject al crear

    var body: some View {
        VStack {
            // Opción 1: Pasar instancia completa
            ChildViewWithInstance(viewModel: viewModel)

            // Opción 2: Pasar Binding a propiedad individual
            ChildViewWithBinding(isEnabled: $viewModel.isEnabled)

            // Opción 3: Pasar valor simple (solo lectura)
            ChildViewWithValue(counter: viewModel.counter)
        }
    }
}

struct ChildViewWithInstance: View {
    @ObservedObject var viewModel: ViewModel  // Para instancia completa
    var body: some View { Text("\(viewModel.counter)") }
}

struct ChildViewWithBinding: View {
    @Binding var isEnabled: Bool  // Para propiedad individual mutable
    var body: some View { Toggle("Enabled", isOn: $isEnabled) }
}

struct ChildViewWithValue: View {
    let counter: Int  // Para valor simple inmutable
    var body: some View { Text("Counter: \(counter)") }
}
```

**Regla clave**: El padre **siempre** crea con `@StateObject`, independientemente de cómo decidas pasar los datos.

## 🔍 Análisis Técnico del Problema

### ¿Por qué se reinstancia con @ObservedObject?

SwiftUI utiliza **structs** para las vistas, que son tipos valor. Cuando SwiftUI necesita redibujar una vista:

1. **Reconstruye el struct completo** de la vista
2. Ejecuta **todo el código de inicialización** nuevamente
3. Si encuentras `@ObservedObject var vm = ViewModel()`, ejecuta `ViewModel()` otra vez
4. Se crea una **nueva instancia**, la anterior se descarta

```swift
// Cada vez que parentCounter cambia, SwiftUI hace esto:
struct ChildView: View {
    @ObservedObject var viewModel = ViewModel()  // ← Se ejecuta OTRA VEZ

    var body: some View { /* ... */ }
}

// Resultado: Nueva instancia → Estado perdido
```

### ¿Cómo lo previene @StateObject?

`@StateObject` usa `@autoclosure` y gestión interna de SwiftUI para:

1. **Ejecutar la inicialización solo una vez** (en el primer render)
2. **Almacenar la instancia** en memoria gestionada por SwiftUI
3. **Reutilizar la misma instancia** en todos los re-renders subsecuentes
4. **Mantener el estado** intacto a través del ciclo de vida de la vista

```swift
struct ChildView: View {
    @StateObject var viewModel = ViewModel()  // ← Se ejecuta SOLO UNA VEZ

    var body: some View { /* ... */ }
}

// Resultado: Misma instancia → Estado preservado ✅
```

### Diagrama del Ciclo de Vida

```
Usuario actualiza @State del padre
         ↓
SwiftUI detecta cambio
         ↓
SwiftUI redibuja vista padre
         ↓
Vista hija necesita redibujarse
         ↓
         ├─→ Con @ObservedObject: Ejecuta init() → Nueva instancia ❌
         │                        → Pérdida de datos
         │                        → Nuevo heap allocation
         │
         └─→ Con @StateObject: Recupera instancia existente ✅
                               → Estado preservado
                               → Sin heap allocation adicional
```

## 🏗️ Estructura del Proyecto

```
Example_StateObject_ObservedObject/
├── ViewModel/
│   └── ViewModel.swift                          # ObservableObject con tracking de instancia
├── Views/
│   ├── DemoView.swift                           # Contenedor principal con tabs
│   ├── ExampleIncorrect.swift                   # Demostración del BUG
│   ├── ExampleCorrect.swift                     # Demostración del uso correcto
│   ├── ComparisonView.swift                     # Comparación lado a lado
│   ├── ExampleWithBindings.swift                # Patrones de paso de datos
│   └── Components/
│       ├── ChildViewWithObservedObject.swift    # ❌ Crea con @ObservedObject (bug)
│       ├── ChildViewWithStateObject.swift       # ✅ Crea con @StateObject
│       ├── ChildViewReceivingInstance.swift     # ✅ Recibe instancia
│       ├── ChildViewWithBinding.swift           # Recibe binding a propiedad
│       └── ChildViewWithValue.swift             # Recibe valor simple
└── Example_StateObject_ObservedObjectApp.swift  # Entry point
```

## 💡 Aprendizajes Clave

1. **La reactividad es idéntica** - Ambos property wrappers observan cambios en `@Published`. La diferencia está en el ciclo de vida, no en la reactividad
2. **Quien crea usa @StateObject** - Sin excepciones. Si escribes `= ViewModel()`, debe ser `@StateObject`
3. **Quien recibe usa @ObservedObject** - La instancia ya existe en memoria, solo la observas
4. **El ciclo de vida debe ser independiente** - El ViewModel debe persistir a través de los re-renders de la vista
5. **El Instance ID revela la verdad** - Si cambia entre re-renders, hay un problema de ciclo de vida
6. **Los logs de consola son evidencia** - Múltiples "init" y "deinit" indican reinstanciación incorrecta
7. **Pasar datos es una decisión independiente** - Usa `@Binding` para propiedades, `@ObservedObject` para instancias, valores simples para lectura

## 📚 Referencias Oficiales

### Video WWDC 2020
**"Data Essentials in SwiftUI"** - Raj Ramamurthy (Apple Engineer)
- 🔗 [developer.apple.com/videos/play/wwdc2020/10040](https://developer.apple.com/videos/play/wwdc2020/10040/)
- ⏱️ Timestamp clave: **25:36 - 26:39**
- 📌 Apple demuestra explícitamente el código incorrecto con `@ObservedObject` y lo etiqueta como "Bad"
- 📌 Muestra la solución con `@StateObject` etiquetada como "Good"

### Citas Clave de Apple

**Sobre el problema:**
> "There's actually a bug lurking here... you're actually going to create a new copy of the object every time... A repeated heap allocation like this can be expensive and slow. It also causes data loss because the object is reset every time."

**Sobre la solución:**
> "I'm happy to tell you that this year we have a tool to solve this problem... so you don't incur unnecessary heap allocations, and you don't lose data."

**Regla fundamental:**
> "Whichever view is the first to create your object must use @StateObject, to tell SwiftUI it is the owner of the data and is responsible for keeping it alive. All other views must use @ObservedObject."

**Recomendación oficial:**
> "Prefer StateObject as a view-owned source of truth for your ObservableObjects."

### Documentación Oficial

- **@StateObject**: [developer.apple.com/documentation/swiftui/stateobject](https://developer.apple.com/documentation/swiftui/stateobject)
- **@ObservedObject**: [developer.apple.com/documentation/swiftui/observedobject](https://developer.apple.com/documentation/swiftui/observedobject)
- **ObservableObject**: [developer.apple.com/documentation/combine/observableobject](https://developer.apple.com/documentation/combine/observableobject)

## 🆕 Alternativa Moderna: @Observable (iOS 17+)

### El Nuevo Paradigma

A partir de **iOS 17 / macOS 14** (WWDC 2023), Apple introdujo el macro `@Observable` como parte del nuevo framework **Observation** (Swift 5.9+). Este enfoque simplifica significativamente la gestión de estado reactivo.

### Diferencias Clave

| Enfoque | iOS/macOS | Clase | Property Wrapper | Para Crear | Para Recibir |
|---------|-----------|-------|------------------|------------|--------------|
| **Tradicional** | iOS 14+ | `ObservableObject` | `@Published` | `@StateObject` | `@ObservedObject` |
| **Moderno** | iOS 17+ | `@Observable` | No necesario | `@State` | `@Bindable` |

### Ejemplo con @Observable

**ViewModel con @Observable:**
```swift
import Observation

@Observable
final class ViewModel {
    var counter: Int = 0  // ✅ No necesita @Published
    var name: String = ""

    let createdAt = Date()

    func increment() {
        counter += 1
    }
}
```

**Vista que crea la instancia:**
```swift
struct ParentView: View {
    @State private var viewModel = ViewModel()  // ✅ @State en lugar de @StateObject

    var body: some View {
        VStack {
            Text("Counter: \(viewModel.counter)")
            Button("Increment") { viewModel.increment() }

            ChildView(viewModel: viewModel)
        }
    }
}
```

**Vista que recibe la instancia:**
```swift
struct ChildView: View {
    @Bindable var viewModel: ViewModel  // ✅ @Bindable en lugar de @ObservedObject

    var body: some View {
        VStack {
            TextField("Name", text: $viewModel.name)  // @Bindable permite bindings
            Text("Counter: \(viewModel.counter)")
        }
    }
}
```

### Ventajas de @Observable

1. **Más simple**: No necesitas heredar de `ObservableObject`
2. **Sin @Published**: Todas las propiedades son observables automáticamente
3. **Mejor rendimiento**: Observación más granular (solo las propiedades que cambian)
4. **Menos código**: `@State` reemplaza a `@StateObject` para objetos
5. **Type-safe**: Mejor integración con el sistema de tipos de Swift

### Cuándo Usar Cada Enfoque

**Usa @Observable + @State/@Bindable si:**
- Tu app soporta **iOS 17+** / **macOS 14+** como mínimo
- Estás iniciando un proyecto nuevo
- Quieres código más moderno y simple

**Usa ObservableObject + @StateObject/@ObservedObject si:**
- Necesitas soportar **iOS 14-16** / **macOS 11-13**
- Tienes código legacy que ya usa este patrón
- Trabajas en un proyecto existente con deployment target anterior

### Compatibilidad

```swift
// ✅ iOS 14+ (Tradicional)
@StateObject private var viewModel = ViewModel()

// ✅ iOS 17+ (Moderno)
@State private var viewModel = ViewModel()
```

**Importante**: Las reglas fundamentales se mantienen:
- **Quien crea** usa `@StateObject` (iOS 14-16) o `@State` (iOS 17+)
- **Quien recibe** usa `@ObservedObject` (iOS 14-16) o `@Bindable` (iOS 17+)

### Migración

Si tienes código con `ObservableObject`, la migración es directa:

```swift
// Antes (iOS 14+)
final class ViewModel: ObservableObject {
    @Published var counter = 0
    @Published var name = ""
}

// Después (iOS 17+)
@Observable
final class ViewModel {
    var counter = 0
    var name = ""
}
```

En las vistas, cambia:
- `@StateObject` → `@State`
- `@ObservedObject` → `@Bindable` (si necesitas bindings) o sin property wrapper (solo lectura)

### Referencias de @Observable

- **Documentación oficial**: [developer.apple.com/documentation/observation](https://developer.apple.com/documentation/observation)
- **WWDC 2023**: "Discover Observation in SwiftUI" - Session 10149
- **Swift Evolution**: [SE-0395 - Observability](https://github.com/apple/swift-evolution/blob/main/proposals/0395-observability.md)

## 🤝 Contribuciones

Este es un proyecto educativo. Si encuentras formas de mejorar las demostraciones o agregar nuevos ejemplos útiles, ¡las pull requests son bienvenidas!

## 📄 Licencia

Este proyecto es de código abierto y está disponible para propósitos educativos.

---

**Creado por**: Eduardo Andrade
**Fecha**: Diciembre 2025
**Propósito**: Educación sobre SwiftUI property wrappers

- LinkedIn: https://linkedin.com/in/eduardo-andrade-0224/
