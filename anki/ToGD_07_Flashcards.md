# Episode 7: Human Interface Devices

## HID Definition

What is a HID?

%

Human Interface Device. A computer device that interacts directly with humans (taking input or delivering output). e.g., Keyboard, Mouse, Controller, Tactile feedback.

[#hid](#) [#hardware](#)

## Polling vs. Interrupts

What is the difference between Polling and Interrupts for handling input?

%

- **Polling:** The game software explicitly checks the state of the device every game loop (simple, potentially wasteful).
- **Interrupts:** The hardware signals the CPU when state changes, suspending execution to handle the input (efficient, no polling needed).

[#hid](#) [#programming](#)

## Dead Zone

What is a Dead Zone in the context of an analog stick?

%

An area around the center of the stick where input is ignored to account for sensor noise and loose mechanical tolerances, preventing unintended movement.

[#hid](#) [#programming](#)

## Normalizing Input

Why is analog input normalization important?

%

It converts raw device-specific values (e.g., -32768 to 32767) into a standard range (e.g., -1.0 to 1.0), making it easier to use in calculations and independent of the hardware.

[#hid](#) [#programming](#)

## Accelerometer vs. Gyroscope

What is the difference between an Accelerometer and a Gyroscope?

%

- **Accelerometer:** Measures proper acceleration (detects tilt relative to gravity and linear motion).
- **Gyroscope:** Measures angular velocity (rotation/spin).
*Often combined to track orientation accurately.*

[#hid](#) [#sensors](#)

## Input Chord

What is a "Chord" in input processing?

%

A group of buttons pressed simultaneously to produce a unique behavior (e.g., Ctrl+C, or L1+R1+Start).

[#hid](#) [#programming](#)

## Context-Sensitive Input

What is context-sensitive input?

%

When the same physical button performs different actions depending on the game state or environment (e.g., "A" button to Jump normally, but to Talk when near an NPC).

[#hid](#) [#design](#)
