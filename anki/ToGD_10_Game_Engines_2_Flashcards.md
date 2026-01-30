# Episode 10: Game Engines - Part 2

## Game Loop

What is the basic structure of the game loop?

%

**Basic Structure:**
```
while (true) {
    Process Input
    Update Game
    Render
}
```

**Purpose:** Master loop that services every subsystem in the engine

Games constantly process even if player does nothing.

[#engines](#) [#game-loop](#) [#basic](#)

## Time Delta

What is time delta (Δt) and why is it important?

%

**Time Delta (Δt):** Amount of time that elapses between frames

**Examples:**
- 30 FPS → Δt = 33.33ms
- 60 FPS → Δt = 16.67ms

**Why Important:**
- Needed for CPU-independent games
- Multiply object speeds by Δt for consistent movement
- Essential for physics calculations

[#engines](#) [#time](#) [#basic](#)

## Explicit Euler Integration

What is Explicit Euler integration and what is its formula?

%

**Simple numerical integration** method for calculating movement.

**Formula:** Δx = v × Δt

**Position next frame:** X₂ = X₁ + v × Δt

**Example:** Spaceship at 40 m/s
- Multiply speed by frame duration
- Get change in position

[#engines](#) [#time](#) [#technical](#)

## CPU-Dependent Games

What are CPU-dependent games and why are they still used?

%

**CPU-Dependent:**
- No measurement of elapsed time
- Speeds specified in **units per frame**
- Faster CPU → faster game
- Old PCs had "Turbo" button to slow down

**Still Used:**
- **Consoles** with homogeneous hardware
- Constant frame rate guaranteed
- Simpler implementation

[#engines](#) [#time](#) [#advanced](#)

## One Thread per Subsystem

What is "one thread per subsystem" parallelism and what are its shortcomings?

%

**Concept:** Each engine subsystem runs in separate thread (Task Parallelism)

**Shortcomings:**
- Number of subsystems ≠ number of cores
- Uneven workload (some subsystems take longer)
- Lots of potential idle time
- Dependencies between subsystems (e.g., rendering depends on physics)

[#engines](#) [#multiprocessor](#) [#advanced](#)

## Scatter/Gather

What is Scatter/Gather (Fork/Join) parallelism?

%

**Data Parallelism approach** for data-intensive tasks

**Scatter:** Subdivide data into smaller sub-units

**Gather:** Combine or finalize results

**Example:** 9000 ray casts → 6 × 1500 (on 6 cores)

**Note:** Threads might have different run times; not all cores busy all the time

[#engines](#) [#multiprocessor](#) [#advanced](#)

## Job Systems

What are job systems in game engines?

%

**General-purpose system** for executing arbitrary units of work (jobs) across multiple cores.

**How it works:**
- Subdivide game loop into independent jobs
- Submit to job system for execution
- Schedules jobs across available cores
- Worker threads in thread pool execute jobs

**Benefit:** **Scales naturally** to hardware with any number of cores

[#engines](#) [#multiprocessor](#) [#advanced](#)

## Frame Time Calculation

How do you calculate frame time for different frame rates?

%

**Frame Time = 1 / FPS**

**Examples:**
- 30 FPS: 1/30 = 0.0333s = **33.33ms**
- 60 FPS: 1/60 = 0.0167s = **16.67ms**
- 120 FPS: 1/120 = 0.0083s = **8.33ms**

[#engines](#) [#time](#) [#basic](#)

## Task vs Data Parallelism

What's the difference between task parallelism and data parallelism in game loops?

%

**Task Parallelism:**
- Different tasks on different cores
- Example: One thread per subsystem (animation, physics, rendering)

**Data Parallelism:**
- Same task on different data
- Example: Scatter/Gather (1000 ray casts split across cores)

[#engines](#) [#multiprocessor](#) [#advanced](#)
