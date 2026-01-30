# Episode 10: Game Engines - Part 2 - Study Summary

## Overview

Game engines use a game loop to continuously update and render the game. Understanding time management and multithreading is essential for performance.

**Exam Relevance**: Focus on the game loop, time delta (Δt), Explicit Euler integration, and multiprocessor patterns.

---

## Key Concepts

### The Game Loop

**Basic Structure:**
```
while (true) {
    Process Input
    Update Game
    Render
}
```

**Purpose:** Master loop that services every subsystem in the engine

**Why Needed:** Games constantly process even if player does nothing

---

### Time Management

#### Frame Rate and Time Deltas

**Frame Rate (FPS/Hz):** How rapidly frames are presented
- 30 FPS → 1/30 sec = 33.33ms per frame
- 60 FPS → 1/60 sec = 16.67ms per frame

**Time Delta (Δt):** Amount of time between frames

#### Explicit Euler Integration

**Formula:** Δx = v × Δt

**Position next frame:** X₂ = X₁ + v × Δt

**Example:** Spaceship flying at 40 m/s
- Multiply speed by frame duration
- Simple numerical integration method

---

### CPU-Dependent vs CPU-Independent Games

#### Old-School CPU-Dependent
- No measurement of elapsed time
- Speeds specified in units per frame
- Faster CPU → faster game
- "Turbo" button on old PCs
- **Still used on consoles** (homogeneous hardware, constant frame rate)

#### CPU-Independent
- Measure Δt each frame
- Multiply speeds by Δt
- Same speed regardless of CPU
- Required for PC games

---

### Multiprocessor Game Loops

#### One Thread per Subsystem (Task Parallelism)
- Each subsystem runs in separate thread
- Master thread controls and synchronizes
- **Shortcomings:** Number of subsystems ≠ cores, uneven workload

#### Scatter/Gather (Fork/Join - Data Parallelism)
- Subdivide data-intensive tasks
- **Scatter:** Divide data into smaller sub-units
- **Gather:** Combine/finalize results
- Example: 9000 ray casts → 6 × 1500

#### Job Systems
- General-purpose system for executing jobs across cores
- Jobs executed by worker threads in thread pool
- Scales naturally to any number of cores
- Modern approach

---

## Exam Focus Points

### Critical Facts to Memorize

**Game Loop:**
- Master loop servicing all subsystems
- Process Input → Update Game → Render (repeat)

**Time Delta:**
- Δt = time between frames
- 30 FPS = 33.33ms, 60 FPS = 16.67ms

**Explicit Euler:**
- Δx = v × Δt
- Simple numerical integration

**Multiprocessor Patterns:**
- Task Parallelism: One thread per subsystem
- Data Parallelism: Scatter/Gather (fork/join)
- Job Systems: Modern approach, scales to any core count

### Potential Exam Questions

- "What is the purpose of the game loop?"
- "What is Explicit Euler integration?"
- "How do CPU-dependent games differ from CPU-independent games?"
- "What are the three main multiprocessor game loop patterns?"

---

## Quick Reference

| FPS | Frame Time |
|-----|------------|
| 30 | 33.33ms |
| 60 | 16.67ms |
| 120 | 8.33ms |

| Pattern | Type | Description |
|---------|------|-------------|
| **One Thread/Subsystem** | Task Parallelism | Each subsystem separate thread |
| **Scatter/Gather** | Data Parallelism | Subdivide and recombine data |
| **Job Systems** | Modern | General-purpose, scales naturally |
