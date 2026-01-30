# Episode 10: Game Engines (Part 2)

## Game Loop

What is the main function of the Game Loop?

%

It is the master loop that services every subsystem in the engine (Input, Game Logic, Rendering, etc.) continuously to create the illusion of a continuous simulation.

[#engine](#) [#loop](#)

## Delta Time ($\Delta t$)

What is Delta Time ($\Delta t$) and why is it used?

%

The time elapsed between two frames. It is used to scale movement and changes (e.g., $x_{new} = x_{old} + velocity * \Delta t$) so the game runs at the same speed regardless of the frame rate.

[#engine](#) [#loop](#)

## Variable vs. Fixed Time Step

Why might a physics engine prefer a fixed time step over a variable one?

%

Physics simulations are sensitive to floating-point errors. A variable $\Delta t$ can lead to unstable or non-deterministic behavior (e.g., objects passing through walls). A fixed step ensures consistency.

[#engine](#) [#physics](#)

## Job System

What is a Job System in the context of Multiprocessor Game Loops?

%

A system that subdivides the game loop's work into small, independent units of work ("jobs") and distributes them across available CPU cores (worker threads), scaling automatically to the hardware.

[#engine](#) [#multithreading](#)

## Scatter / Gather

What is the Scatter / Gather pattern in parallel processing?

%

- **Scatter:** Subdividing a large data set or task into smaller chunks to be processed in parallel.
- **Gather:** Collecting and combining the results from the parallel tasks back into a coherent whole.

[#engine](#) [#multithreading](#)
