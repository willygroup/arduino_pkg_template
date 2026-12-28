/**
 * @file TemplateCore.cpp
 * @brief Implementation file for the TemplateCore Arduino library.
 */

#include "TemplateCore.h"

TemplateCore::TemplateCore(uint8_t pin)
    : _pin(pin), _value(0), _lastUpdateMs(0) {}

bool TemplateCore::begin() {
    pinMode(_pin, INPUT);
    _lastUpdateMs = millis();
    return true;
}

void TemplateCore::update() {
    uint32_t now = millis();
    if (now - _lastUpdateMs >= DEFAULT_TIMEOUT_MS) {
        _lastUpdateMs = now;
        _value = analogRead(_pin);
    }
}

int32_t TemplateCore::getValue() const {
    return _value;
}

int32_t TemplateCore::legacyMethod() const {
    return getValue();
}
