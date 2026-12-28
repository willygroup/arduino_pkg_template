# arduino_lib_template

[![CI][ci-badge]][ci-url]
[![License][license-badge]][license-url]

A brief description of `LibraryTemplate` and its core purpose for Arduino and compatible microcontrollers.

## Features

- Compatible with all Arduino architectures (`architectures=*`)
- Non-blocking update architecture
- Clean, documented C++ API

## Installation

### Arduino IDE

1. Download the latest release `.zip` archive from the [Releases][releases-url] page.
2. Open the Arduino IDE and navigate to **Sketch** > **Include Library** > **Add .ZIP Library...**
3. Select the downloaded `.zip` file.

### PlatformIO

Add the library to your `platformio.ini` file under `lib_deps`:

#### Directly from GitHub
```ini
[env:uno]
platform = atmelavr
board = uno
framework = arduino
lib_deps = 
    https://github.com/willygroup/arduino_lib_template.git#v1.0.0
```

#### Via PlatformIO Registry (if published)
```ini
[env:uno]
platform = atmelavr
board = uno
framework = arduino
lib_deps =
    willygroup/LibraryTemplate@^1.0.0
```

## Quick Start

```cpp
#include <LibraryTemplate.h>

LibraryTemplate sensor(A0);

void setup() {
    Serial.begin(115200);
    sensor.begin();
}

void loop() {
    sensor.update();
    Serial.println(sensor.getValue());
    delay(1000);
}
```

## API Reference

### `LibraryTemplate(uint8_t pin)`
Constructs a new instance bound to the specified GPIO `pin`.

### `bool begin()`
Initializes pin modes and internal timers. Returns `true` on success.

### `void update()`
Polls and updates internal state. Should be called continuously inside `loop()`.

### `int32_t getValue() const`
Returns the latest processed reading as a signed 32-bit integer.

## Local Development

A `Makefile` is provided to automate linting and multi-architecture builds locally without polluting global system paths.

1. **Install local tools and cores (`./bin`):**
   ```bash
   make setup
   ```
2. **Run strict compliance checks:**
   ```bash
   make lint
   ```
3. **Compile examples for AVR and ESP32:**
   ```bash
   make compile-all
   ```
4. **Clean build artifacts and local binaries:**
   ```bash
   make clean
   ```

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

[ci-badge]: https://github.com/willygroup/arduino_lib_template/actions/workflows/ci.yml/badge.svg
[ci-url]: https://github.com/willygroup/arduino_lib_template/actions/workflows/ci.yml
[license-badge]: https://img.shields.io/badge/License-MIT-blue.svg
[license-url]: LICENSE
[releases-url]: https://github.com/willygroup/arduino_lib_template/releases
