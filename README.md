# Dice Roller — Entrega individual

App Flutter sencilla para la entrega individual del curso **Desarrollo de App** del Departamento de Mecatrónica e Ingeniería Biomédica del Tec de Monterrey (Abril 2026).

Demuestra los conceptos básicos vistos en el taller: widgets, estado (`StatefulWidget`), navegación entre pantallas, botones, lógica `if/else`, y animaciones.

---

## Para qué sirve

Es un simulador de dado virtual: tocas un botón y obtienes un valor aleatorio del 1 al 6, como si tiraras un dado físico. Lleva la cuenta de cuántas tiradas has hecho.

Sirve para:
- Tomar decisiones aleatorias (juegos de mesa sin dado físico)
- Demostrar generación de números pseudoaleatorios en una UI Flutter
- Practicar el patrón de navegación entre pantallas y manejo de estado

---

## Cómo funciona

### Flujo de la app

1. **Pantalla Home**: muestra título, ícono y un botón **"Tirar dado"**.
2. Al tocar el botón → navegación a la pantalla de dado.
3. **Pantalla Dice**: dado grande con gradiente morado, número actual, contador de tiradas.
4. **Tap en "Tirar"** → animación de rotación + nuevo número aleatorio + contador `+1`.
5. **Tap en el ícono de refresh (app bar)** → reinicia el contador a 0.
6. **Tap en "Volver"** → regresa a Home.

### Stack técnico

| Componente | Tecnología | Versión |
|------------|------------|---------|
| Framework | Flutter | 3.38.3 |
| Lenguaje | Dart | 3.10.1 |

Sin librerías externas — solo Flutter puro.

### Arquitectura

```
lib/
├── main.dart                    # entrypoint + tema oscuro
└── screens/
    ├── home_screen.dart         # pantalla de bienvenida
    └── dice_screen.dart         # pantalla del dado con la lógica
```

### Lógica del dado

```dart
final _random = Random();
int _currentFace = 1;

void _rollDice() {
  setState(() {
    _currentFace = _random.nextInt(6) + 1;  // 1..6
    _rollCount++;
  });
  _controller..reset()..forward();          // anim de rotación
}
```

El `if/else` está en `_faceEmoji(int face)` que mapea el número a su carácter Unicode de dado (⚀ ⚁ ⚂ ⚃ ⚄ ⚅).

---

## Cómo correr

### En emulador o desktop

```bash
flutter pub get
flutter run -d linux       # desktop linux
flutter run -d <device>    # cualquier dispositivo en `flutter devices`
```

### En celular físico

Sigue el mismo flujo que se documenta para apps Flutter:

1. Activa modo desarrollador + Depuración USB en el cel
2. Conecta el cel por USB
3. `flutter devices` debe ver tu cel
4. `flutter install -d <device-id> --debug`

---

## Tests

```bash
flutter test
```

Cubre:
- App arranca en Home y se puede navegar a Dice
- El contador de tiradas se incrementa al presionar "Tirar"

---

## Licencia

Uso académico — ITESM Mecatrónica/Biomédica.
