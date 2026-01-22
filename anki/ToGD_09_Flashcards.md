# Episode 9: Game Engines (Part 1)

## Soft Real-Time System

Why are video games considered "Soft Real-Time Systems"?

%

Because missing a deadline (frame) degrades the experience (lag/stutter) but is not catastrophic (unlike a "Hard" system like a nuclear plant controller or avionics).

[#engine](#) [#concepts](#)

## Game Engine Definition

What is a Game Engine?

%

A software framework designed for the creation and development of video games, providing reusable components for common tasks (rendering, physics, input, audio) to avoid reinventing the wheel.

[#engine](#) [#concepts](#)

## Data-Driven Architecture

Why is data-driven architecture important for game engines?

%

It allows the behavior and content of the game to be defined by data (assets, scripts, configuration) rather than hard-coded, making the engine flexible and reusable for different games.

[#engine](#) [#architecture](#)

## Asset Conditioning Pipeline (ACP)

What is the Asset Conditioning Pipeline?

%

The process of converting raw assets from Digital Content Creation (DCC) tools (like Maya/Photoshop) into optimized, engine-ready formats.

[#engine](#) [#assets](#)

## Game Loop (Numerical Model)

How does a game simulation typically advance time?

%

Using a **Numerical Model** executed in a loop. It repeatedly calculates the state of the world at discrete time steps ($t + \Delta t$).

[#engine](#) [#architecture](#)

## Layered Architecture

What is the typical dependency direction in a layered game engine architecture?

%

Upper layers (Game Specifics) depend on lower layers (Core Systems, Platform Layer). Circular dependencies should be avoided.

[#engine](#) [#architecture](#)
