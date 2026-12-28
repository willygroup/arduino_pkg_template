/**
 * @file LibraryTemplate.h
 * @brief Main header file for the LibraryTemplate Arduino library.
 * @version 1.0.0
 * @date 2026-12-28
 */

#ifndef LIBRARY_TEMPLATE_H
#define LIBRARY_TEMPLATE_H

#include <Arduino.h>

/**
 * @brief Default timeout in milliseconds.
 */
constexpr uint32_t DEFAULT_TIMEOUT_MS = 1000;

/**
 * @class LibraryTemplate
 * @brief Core class providing the primary functionality of the library.
 */
class LibraryTemplate {
public:
    /**
     * @brief Construct a new LibraryTemplate object.
     * @param pin Target GPIO pin number.
     */
    explicit LibraryTemplate(uint8_t pin);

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

#endif // LIBRARY_TEMPLATE_H
