/**
 * @file LibraryTemplate.cpp
 * @brief Implementation file for the LibraryTemplate Arduino library.
 */

#include "LibraryTemplate.h"

LibraryTemplate::LibraryTemplate(uint8_t pin)
    : _pin(pin), _value(0), _lastUpdateMs(0) {}

bool LibraryTemplate::begin() {
    pinMode(_pin, INPUT);
    _lastUpdateMs = millis();
    return true;
}

void LibraryTemplate::update() {
    uint32_t now = millis();
    if (now - _lastUpdateMs >= DEFAULT_TIMEOUT_MS) {
        _lastUpdateMs = now;
        _value = analogRead(_pin);
    }
}

int32_t LibraryTemplate::getValue() const {
    return _value;
}

int32_t LibraryTemplate::legacyMethod() const {
    return getValue();
}
