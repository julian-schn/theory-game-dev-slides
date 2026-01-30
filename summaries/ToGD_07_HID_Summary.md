# Episode 7: Human Interface Devices - Study Summary

## Overview

Human Interface Devices (HIDs) are how players interact with games. Understanding input handling is essential for responsive gameplay.

**Exam Relevance**: Focus on polling vs interrupts, deadzones, chords, and gestures.

---

## Key Concepts

### Input Handling Methods

#### Polling
- **Querying device state once per game loop iteration**
- Used for simple devices (gamepads, joysticks)
- **Characteristics:**
  - Minimal source code needed
  - Application must query frequently enough
  - APIs typically unique to hardware
- **Examples:** XInputGetState(), PADRead()

#### Interrupts / Callbacks / Messages
- **Device communicates via hardware interrupts**
- **Interrupt:** Electronic signal that causes CPU to temporarily suspend main program
- Interrupt handler reads device state, stores for later
- **Typical for:** Mouse and keyboard
  - No continuous stream when mouse not moving
- **Device callbacks** can be registered when state changes
- **Examples:** glutMouseFunc(), WndProc()

#### Wireless Devices
- Cannot read via registers/memory-mapped I/O
- Software "talks" via Bluetooth protocol
- **Additional error handling needed:**
  - Connection problems
  - Transmission delays
  - Low battery power
- Often handled by separate thread
- From programmer perspective: Looks like polled device

---

### Runtime Concepts

#### Deadzones
- **Threshold to ignore noise** from analog sticks
- Example: Ignore input < 10% tilt
- Prevents unintended movement from stick drift

#### Chord
- **Pressing multiple buttons simultaneously**
- Example: Ctrl+Alt+Delete

#### Gesture
- **Sequence of inputs over time**
- Example: Konami code (↑ ↑ ↓ ↓ ← → ← → B A)

---

## Exam Focus Points

### Critical Facts to Memorize

**Input Handling Methods:**
- **Polling:** Query device state each frame (simple devices)
- **Interrupts:** Hardware signals CPU when ready (mouse/keyboard)
- Wireless: Bluetooth protocol, separate thread

**Runtime Concepts:**
- **Deadzone:** Threshold to ignore analog stick noise
- **Chord:** Multiple buttons simultaneously
- **Gesture:** Sequence of inputs over time

### Potential Exam Questions

- "What is the difference between polling and interrupt-driven input?"
- "What is a deadzone and why is it necessary?"
- "Give an example of a chord and a gesture"
- "How do wireless controllers differ from wired in terms of input handling?"

---

## Quick Reference

| Method | Use Case | Characteristics |
|--------|----------|----------------|
| **Polling** | Gamepads, joysticks | Query each frame, simple |
| **Interrupts** | Mouse, keyboard | CPU signaled when ready, efficient |
| **Wireless** | Bluetooth controllers | Separate thread, error handling |

| Concept | Definition | Example |
|---------|------------|---------|
| **Deadzone** | Ignore small inputs | < 10% stick tilt |
| **Chord** | Multiple buttons at once | Ctrl+C |
| **Gesture** | Input sequence | Konami code |
