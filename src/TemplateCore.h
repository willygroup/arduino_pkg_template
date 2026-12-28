/**
 * @file TemplateCore.h
 * @brief Main header file for the TemplateCore Arduino library.
 * @version 1.0.0
 * @date 2026-12-28
 */

#ifndef TEMPLATE_CORE_H
#define TEMPLATE_CORE_H

#include <Arduino.h>

/**
 * @brief Default timeout in milliseconds.
 */
constexpr uint32_t DEFAULT_TIMEOUT_MS = 1000;

/**
 * @class TemplateCore
 * @brief Core class providing the primary functionality of the library.
 */
class TemplateCore {
public:
    /**
     * @brief Construct a new TemplateCore object.
     * @param pin Target GPIO pin number.
     */
    explicit TemplateCore(uint8_t pin);

    /**
     * @brief Initialize hardware peripherals and internal state.
     * @return true if initialization succeeded, false otherwise.
     */
    bool begin();

    /**
     * @brief Periodic update routine to be called inside loop().
     */
    void update();

    /**
     * @brief Read the current processed value.
     * @return int32_t Current value.
     */
    int32_t getValue() const;

    /**
     * @brief Legacy method kept for backward compatibility.
     * @deprecated Use getValue() instead.
     * @return int32_t Current value.
     */
    [[deprecated("Use getValue() instead")]]
    int32_t legacyMethod() const;

private:
    uint8_t _pin;
    int32_t _value;
    uint32_t _lastUpdateMs;
};

#endif // TEMPLATE_CORE_H
