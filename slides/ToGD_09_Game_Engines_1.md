# Episode 9: Game Engines – Part 1/2

> **Course:** Theory of Game Development
> **Source:** ToGD_09_Game_Engines_1.pdf

---

## What is a Game?

### Video Games are Soft Real-Time Simulations

Scientific definition: **"soft real-time interactive agent-based computer simulations"**

### Computer Simulation

- A subset of a (imaginary) world is modeled mathematically so that it can be manipulated by a computer
- The model is an approximation to and a simplification of (an imaginary) reality, because it is impractical to include every detail, like atoms or quarks
- **Approximation and simplification are two of the game developer's most powerful tools!**

### Agent-based Simulation

- A simulation in which number of distinct entities (agents) interact
- Due to this nature, object-oriented languages are very well suited to create agent-based simulations

### Interactive Real-time Simulations

- The state changes over time (dynamic)
- Unpredictable player inputs (interactivity)
- Real-time response and feedback

### Soft Real-time Systems

- A system in which missed deadlines are not catastrophic
  - If the frame-rate dies, the human player generally doesn't!

### Hard Real-time Systems

- Any missed deadline can have severe consequences
  - Possibly even the death of the human operator!
- Examples:
  - The avionics system in a helicopter
  - The control rod system in a nuclear power plant

**⇒ Games are soft real-time systems!**

---

## Deadlines

### Games Have Numerous Deadlines to Meet

- Rendering (~30 frames / second)
- Physics (~120 updates / second)
- Artificial Intelligence (~think once per second)
- Audio Library (~60 updates / seconds)
- … and many more!

**⇒ Different lengths and priorities!**

### How Are These Deadlines Typically Prioritized?

- **High:** Audio / Physics
- **Lower:** Rendering
- **Lowest:** AI

---

## Mathematical Models

### Analytic Model (Closed-form)

- Can be evaluated any value of its independent variables
- Example: Rigid body falling under the influence of gravity

```
y(t) = (1/2)gt² + v₀t + y₀
```

- Very convenient, when such a model can be found...
  - Many mathematical problems don't have a closed-form solution
  - Player input is unpredictable
- **We can not hope to model the entire game analytically**

### Numerical Model

- Same example: Rigid body falling under the influence of gravity
- The height at some future time (t + Δt) can be found as a function of the height and its first and second time derivatives at the current time t

```
y(t+Δt) = f(y(t), ẏ(t), ÿ(t), ...)
```

- Typically implemented by running calculations repeatedly
  - Determine the systems state at each discrete time step
- **Games work this way!**
  - A "Game Loop" runs repeatedly
  - Each game system updates its state for the next discrete time step
  - Results are then "rendered"
  - Graphics, Sound and other output

---

## What is a Game Engine?

### Historical Development

**The term Game Engine arose in the mid 1990s**

- id Software's Doom was architected with a reasonable separation between its core components and its game specific components
- Developers began re-tooling games into new products

**In the late 1990s** games like Unreal and Quake III Arena were designed with modding in mind
- Highly customizable engines with scripting languages (e.g. Quake C)
- Engine licensing became viable secondary revenue stream for developers

**Examples:**
- **Doom (1993)** - Early separation of engine and content
- **UnrealEd 1.0 (1998)** - Visual editor for game development
- **Quake III Arena (1999)** - Modular engine design

### Modern Game Engines

**Today, most developers license game engines to create their games**

- Reuse of significant proportions of key software components
- Still a considerable investment in custom software engineering
- **Usually much more economical than developing everything in-house**

**Examples of modern game engines:**
- **Unreal Engine** - Used for Fortnite
- **Godot** - Used for Deponia (PS4, iOS)
- **Unity** - Used for Outer Wilds

---

## Engine vs. Game

### The line between a game and its engine is often blurry

- Towards the end of production, the line usually gets even blurrier

### Arguably, a data-driven architecture is what makes the difference

- Game engines should be extensible, so that they can be used to create many different types of games

### Re-usability Gamut

**There will always be a trade-off between optimality and generality**

Spectrum from least to most reusable:
1. **Cannot be used to build more than one game** (e.g., Pac Man)
2. **Can be customized to make very similar games** (e.g., Hydro Thunder Engine)
3. **Can be modded to build any game in a specific genre** (e.g., Quake III Engine)
4. **Can be used to build any game imaginable** (e.g., Unity, UE4, Source Engine) - Probably impossible to achieve perfectly

*Example: Gravity Cub3d*

---

## Offline and Runtime Components

### A Game Engine Generally Consists Of...

- **Offline components** (aka tool suite)
- **Runtime components**

```
┌─────────┐     ┌──────────────┐     ┌──────┐
│ Tools   │ ←→  │ Game Engine  │ ←→  │ Game │
│         │     │ Offline|Runtime│    │      │
└─────────┘     └──────────────┘     └──────┘
                      ↕
              ┌──────────────┐
              │  Resources   │
              │ [images of   │
              │ characters,  │
              │ textures,    │
              │ meshes,      │
              │ sounds, etc.]│
              └──────────────┘
```

---

## Runtime Engine Architecture

### Game Engines Are Built in Layers

- Upper layers depend on lower layers
- Circular dependencies should be avoided

*[Image: Comic showing the importance of solid foundations in software architecture - "Clean slate. Solid foundations. THIS TIME I will build things the RIGHT WAY" → "MUCH LATER... OH MY. I'VE DONE IT AGAIN, HAVEN'T I?"]*

### Layered Architecture

From top to bottom:

```
┌────────────────────────────────────┐
│   Game-Specific Subsystems         │
├────────────────────────────────────┤
│   Gameplay Foundations             │
├──────────┬──────────┬──────────────┤
│Rendering │ Skeletal │Online│ Audio │
│ Engine   │Animation │Multipl│      │
├──────────┼──────────┼───────┼──────┤
│ Prof. &  │Collision │  HID  │      │
│   Dbg.   │& Physics │       │      │
├────────────────────────────────────┤
│         Resources                  │
├────────────────────────────────────┤
│        Core Systems                │
├────────────────────────────────────┤
│  Platform Independence Layer       │
├────────────────────────────────────┤
│       3rd Party SDKs               │
├────────────────────────────────────┤
│   OS / Drivers / Hardware          │
└────────────────────────────────────┘
```

---

## Hardware and Platform Layers

### 3rd Party SDKs

- Graphics (DirectX, OpenGL, Vulkan, LibGCM, …)
- Data structures and algorithms (STL, Boost, …)
- Also physics, character animation, AI, sound, and so on

### Platform Independence Layer

- Shields the rest of the engine from the knowledge of the platform
- Typically wraps around...
  - Platform detection, data types, file system, network code, hi-res timer, threading, graphics, physics, …

---

## Core Systems

### Core Systems Layer

- Assertions
- Memory management
- Math library (vectors, matrices, quaternions, …)
- Custom data structures and algorithms

### Resources Layer

- Resource manager (eventually with a unified interface)
- Typically distinct types for every resource with dedicated loaders
  - Mesh resource, texture resource, shader resource, sound resource, …
- Advanced functionalities such as streaming or hot-reloading

---

## High-Level Systems

### Rendering Pipeline

**Low-Level Renderer:**
- Renders geometric primitives
- Materials, lights, cameras, text, debug drawing, ...
- Implements a graphics device interface

**Scene Graph / Culling Optimizations:**
- Spatial hash, occlusion, LOD system, ...

**Visual Effects:**
- Light mapping, dynamic shadows, HDR, particle systems, post effects, ...

**Front End:**
- Heads-up display, full motion video, in-game cinematics, GUI, menus, ...

*[Images showing: Crysis 2 in-game screenshot, scene graph diagram, graphics rendering examples]*

### Animation and Physics

**Skeletal Animation:**
- Playback, blending, inverse kinematics, post-processing, animation states, ...

**Skeletal Mesh Rendering** (connected to Low-Level Renderer)

**Profiling & Debugging:**
- Recording and playback, performance statistics, in-game console/menu, ...
- Text, fonts, debug drawing

**Collision & Physics:**
- Rigid bodies, shapes, forces, queries, phantoms, world, ...
- **Ragdoll Physics** integration

*[Image: Screenshot showing ragdoll physics in action]*

### Input and Audio

**Online Multiplayer:**
- Match-making
- Object authority policy
- Game state replication
- …

**Audio:**
- Audio playback and management
- DSP and effects
- 3D sound model
- SFX, speech, music, atmosphere

**Human Interface Devices (HID):**
- Keyboard, mouse, game controllers
- Custom input mapping
- Chords, sequences, gestures
- Input and output (rumble, LED, ...)

*[Images showing: Gaming keyboard and mouse, Xbox One console, PlayStation controller, Guitar Hero controller, arcade stick, smartphone]*

---

## Gameplay Systems

### Gameplay Foundations

- Game Worlds and Object Models
- Scripting and Event System
- High-Level Game Flow System (e.g. FSM)
- Artificial Intelligence Foundations

*[Image: Unreal Engine hierarchical object attachment system showing skeletal mesh with sockets]*

### Game Specific Subsystems

- Player mechanics
- Game cameras
- Artificial intelligence
- Game-specific rendering
- Weapons, vehicles, puzzles, power-ups, quests, enemies, …

**⇒ If a clear line could be drawn between the engine and the game, it would be below this layer!**

---

## Tools and the Asset Pipeline

### Digital Content Creation (DCC)

- Used to create a game engine's input data
- Output data is rarely suitable for direct in-game use

### The Asset Conditioning Pipeline (ACP)

Typically involves three stages:
1. **Exporters**
2. **Resource compilers**
3. **Resource linkers**

### The Resource Database

Typically stores:
- All resources and their interdependencies
- The metadata needed for the ACP

```
┌──────────────┐
│  DCC Tools   │
│  [Maya, etc] │
└──────┬───────┘
       │
       ↓
┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│ Characters  │  │  Textures   │  │   Meshes    │
└──────┬──────┘  └──────┬──────┘  └──────┬──────┘
       │                │                 │
       └────────┬───────┴─────────────────┘
                ↓
         ┌─────────────┐
         │     ACP     │
         └──────┬──────┘
                ↓
         ┌─────────────┐
         │    Game     │
         └─────────────┘
```

---

## Tool Architecture

### 1. Stand Alone Tools Architecture

- The tools are built independently from the game engine
- The engine may provide plugins
- Possible communication via TCP/IP

**Examples:**
- **Havok Visual Debugger** - Physics visualization tool
- **Autodesk Maya** - 3D modeling and animation software

```
┌────────────────┐
│ Runtime Engine │
├────────────────┤  ┌────────────┐
│  Core Systems  │  │ Tools and  │
├────────────────┤  │   World    │
│   Platform     │  │  Builder   │
│ Independence   │  └────────────┘
├────────────────┤
│ 3rd Party SDKs │
├────────────────┤
│    Drivers     │
├────────────────┤
│Operating System│
├────────────────┤
│   Hardware     │
└────────────────┘
```

### 2. Tools Built on a Framework Shared with the Game

- Ideally, the tools can then run on the development PC and on the target platform
- This is especially useful for console development
- Short turn around times
- Representative results

**Example:** PlayStation 4 Development Kit workflow

```
┌────────────────┐  ┌────────────┐
│                │  │ Tools and  │
│ Runtime Engine │  │   World    │
│                │  │  Builder   │
├────────────────┤  └────────────┘
│  Core Systems  │
├────────────────┤
│   Platform     │
│ Independence   │
├────────────────┤
│ 3rd Party SDKs │
├────────────────┤
│    Drivers     │
├────────────────┤
│Operating System│
├────────────────┤
│   Hardware     │
└────────────────┘
```

### 3. Tools Built Into the Game Itself

- The tools have access to the full range of the data structures used by the game engine
- Only one representation is needed
- Running the game from within the editor is very fast

**Examples:**
- **Unreal Engine 4 Editor** - Integrated development environment
- **Unity 5 Editor** - Built-in game development tools

```
┌────────────┐
│World       │
│Builder     │  ┌────────────┐
├────────────┤  │   Other    │
│Runtime     │  │   Tools    │
│ Engine     │  └────────────┘
├────────────┤
│Core Systems│
├────────────┤
│3rd Party   │
│   SDKs     │
├────────────┤
│  Drivers   │
├────────────┤
│ Operating  │
│  System    │
├────────────┤
│ Hardware   │
└────────────┘
```

*[Images showing: Unity and Unreal Engine editors with integrated play buttons]*

---

## Conclusions

### Video Games are Soft Real-Time Simulations

- Missed deadlines are not catastrophic

### Game Engines...

- Are extensible systems with a data-driven architecture
- Make multi-platform development much easier
- Comprise offline and runtime components
- Are architected in multiple layers
- Are extremely huge and complex software systems
- Allow to manage complex asset pipelines
- Utilize various different tool architectures

---

## Image Sources

- Game development comics and illustrations
- Software architecture diagrams
- Game engine screenshots (Unity, Unreal Engine, Godot)
- Development tool screenshots (Maya, PlayStation DevKit)
- Historical game screenshots (Doom, Quake III Arena, Unreal)

---

*Transcribed from Theory of Game Development lecture slides*
