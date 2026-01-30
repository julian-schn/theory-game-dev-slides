# Episode 9: Game Engines - Part 1

## Game Definition

What is the scientific definition of a video game?

%

**"Soft real-time interactive agent-based computer simulations"**

Breaking it down:
- **Soft real-time:** Missed deadlines not catastrophic
- **Interactive:** Player input, unpredictable
- **Agent-based:** Multiple entities interact
- **Computer simulations:** Mathematical model of world

[#engines](#) [#basic](#)

## Soft vs Hard Real-Time

What is the difference between soft and hard real-time systems?

%

**Soft Real-Time:**
- Missed deadlines are **not catastrophic**
- If frame rate drops, player doesn't die
- **Games are soft real-time**

**Hard Real-Time:**
- Missed deadlines can have **severe consequences**
- Possibly death of human operator
- **Examples:** Helicopter avionics, nuclear power plant control rods

[#engines](#) [#basic](#)

## Why Games are Soft Real-Time

Why are games considered "soft" real-time systems?

%

If the frame rate drops (missed deadline), **the human player generally doesn't die** - it's just a performance issue.

Contrast with hard real-time (avionics): Missed deadline could cause actual death.

[#engines](#) [#basic](#)

## Engine Architecture Layers

What are the main architecture layers of a game engine?

%

**From bottom to top:**

1. **Platform Layer:** OS, Drivers, SDKs
2. **Core Systems:** Memory, Math
3. **Resource Manager:** Loading assets
4. **Rendering/Audio/Physics:** Subsystems
5. **Gameplay:** Game-specific logic

[#engines](#) [#architecture](#) [#basic](#)

## Approximation and Simplification

What are the game developer's most powerful tools according to the definition?

%

**Approximation and simplification**

**Reason:**
- Impractical to model every detail (atoms, quarks)
- Game is a **simplified mathematical model** of an imaginary world
- Must choose what to simulate and what to approximate

[#engines](#) [#game-design](#)

## Agent-Based Simulation

What does "agent-based simulation" mean in the context of games?

%

A simulation in which a **number of distinct entities (agents) interact**.

**Why relevant:**
- Object-oriented languages are well-suited for this
- Each game object/character is an "agent"
- Agents have behaviors and interact with each other

[#engines](#) [#technical](#)

## Interactive Real-Time

What characterizes "interactive real-time" in games?

%

**Three aspects:**

1. **State changes over time** (dynamic)
2. **Unpredictable player inputs** (interactivity)
3. **Real-time response and feedback**

[#engines](#) [#basic](#)
