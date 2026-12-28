/**
 * @file BasicUsage.ino
 * @brief Basic example demonstrating how to initialize and read from TemplateCore.
 */

#include <TemplateCore.h>

constexpr uint8_t SENSOR_PIN = A0;

TemplateCore sensor(SENSOR_PIN);

void setup() {
    Serial.begin(115200);
    while (!Serial) {
        ; // Wait for serial port to connect
    }

    if (!sensor.begin()) {
        Serial.println(F("Error: Failed to initialize TemplateCore."));
        while (true) {
            delay(1000);
        }
    }

    Serial.println(F("TemplateCore initialized successfully."));
}

void loop() {
    sensor.update();

    static uint32_t lastPrintMs = 0;
    if (millis() - lastPrintMs >= 1000) {
        lastPrintMs = millis();
        Serial.print(F("Current value: "));
        Serial.println(sensor.getValue());
    }
}

