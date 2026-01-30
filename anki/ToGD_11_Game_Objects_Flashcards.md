# Episode 11: Game Objects

## Static vs Dynamic Elements

What is the difference between static and dynamic game elements?

%

**Static Elements:**
- Background, terrain, buildings, roads
- Don't move or actively interact
- Can be **optimized** (precomputed lighting)
- **Cheaper** in CPU resources

**Dynamic Elements:**
- Characters, vehicles, weapons, power-ups
- **Game objects** - state changes over time
- **More expensive** (CPU intensive)
- Higher ratio → more "alive" world

[#game-objects](#) [#basic](#)

## Game State

What is "game state"?

%

**Game State:** The **current state of ALL dynamic game world elements**, taken as a whole.

Includes positions, orientations, health, inventory, and all other attributes of all game objects at a given moment.

[#game-objects](#) [#basic](#)

## Deadly Diamond Problem

What is the "Deadly Diamond" problem in multiple inheritance?

%

**Problem:** Multiple inheritance can lead to an object that contains **multiple copies of its base class's members**.

**Example:**
```
    ClassA
   /      \
ClassB    ClassC
   \      /
    ClassD  ← Contains ClassA twice!
```

**Solution:** Most game studios **prohibit or severely limit** multiple inheritance.

[#game-objects](#) [#object-centric](#) [#advanced](#)

## Bubble-Up Effect

What is the "Bubble-Up Effect" in game object hierarchies?

%

**Bubble-Up Effect:** Features "bubble up" to common base classes as code sharing needs increase.

**Example:** Unreal's **Actor** class contains:
- Rendering, animation, physics
- World interaction, audio effects
- Network replication
- Object creation/destruction

**Problem:** Makes encapsulating subsystem functionality very difficult. Root class becomes bloated with features not all objects need.

[#game-objects](#) [#object-centric](#) [#advanced](#)

## Composition Over Inheritance

What does "composition over inheritance" mean and why is it beneficial?

%

**Inheritance (is-a):** PhysicalObject **is-a** RenderableObject
**Composition (has-a):** GameObject **has-a** Transform, **has-a** RigidBody

**Benefits:**
- **Select only features needed** for each object type
- Components **decoupled** from each other
- Subsystems remain **distinct and well-encapsulated**
- **Flexible** - easy to create new object types

[#game-objects](#) [#object-centric](#) [#basic](#)

## Component-Based Design

What is component-based design for game objects?

%

**Concept:** GameObject is a **container of Components**

**Example Components:**
- **Transform:** Position, rotation, scale
- **MeshInstance:** Visual representation
- **AnimationController:** Animation state
- **RigidBody:** Physics properties

Each GameObject selects which components it needs. Very flexible and modular.

[#game-objects](#) [#object-centric](#) [#basic](#)

## Property-Centric Architecture

What is a property-centric architecture?

%

**Think in terms of attributes** rather than objects.

**Structure:**
- Each object has **unique ID**
- Properties stored in **tables keyed by ID**
- Like a **relational database**

**Example:**
```
Position Table:
- Object1 = (0, 3, 15)
- Object2 = (–12, 0, 8)

Health Table:
- Object2 = 15
```

[#game-objects](#) [#property-centric](#) [#advanced](#)

## Property-Centric Pros and Cons

What are the pros and cons of property-centric design?

%

**Pros:**
- More **memory efficient** (only store data in use)
- Easier **data-driven** design
- **More cache-friendly** (struct of arrays vs array of structs)

**Cons:**
- Harder to **enforce property relationships**
- Difficult to implement **large-scale behaviors**
- **Trickier to debug** (can't inspect all properties at once)

[#game-objects](#) [#property-centric](#) [#advanced](#)

## Mix-In Classes

What are mix-in classes?

%

**Mix-In Classes:** Standalone classes with **no base class** that can be "patched in" to a hierarchy.

**Rules:**
- Object may have **multiple parent classes** but only **one grandparent**
- Inherit from any number of mix-ins
- Common functionality factored into mix-in

**Purpose:** Add functionality without deep inheritance or deadly diamond.

[#game-objects](#) [#object-centric](#) [#advanced](#)

## ECS (Entity Component System)

What is an Entity Component System (ECS)?

%

**ECS:** Modern high-performance game object model

**Characteristics:**
- **Entities** with **components** of data
- **Composition over inheritance**
- Entity defined by its **components**, not by type
- Often combined with **job systems**
- Very **cache-efficient**

**Example:** Player = Entity with Position + Sprite + Input + Velocity components

[#game-objects](#) [#ecs](#) [#advanced](#)

## Data Oriented Design (DOD)

What is Data Oriented Design (DOD)?

%

**DOD:** Motivated by **efficient CPU cache usage**

**Focus:**
- **Data layout** (separating and sorting fields)
- Think about **transformations** of data
- Functions that transform data
- **Procedural** programming style

**Goal:** Maximize cache hits by organizing data for how it's accessed, not how it's conceptually organized.

[#game-objects](#) [#dod](#) [#advanced](#)

## Struct of Arrays vs Array of Structs

Why is "struct of arrays" more cache-friendly than "array of structs"?

%

**Array of Structs (AoS):**
```
[{pos, health, sprite}, {pos, health, sprite}, ...]
```
- Reading position requires loading health/sprite too (cache waste)

**Struct of Arrays (SoA):**
```
positions: [pos, pos, pos, ...]
health: [health, health, ...]
```
- Reading all positions is **sequential** (perfect for cache)

**Property-centric uses SoA** → better cache performance

[#game-objects](#) [#property-centric](#) [#technical](#) [#advanced](#)

## Multidimensional Taxonomy Problem

What is the multidimensional taxonomy problem in object hierarchies?

%

**Problem:** Hierarchies can only classify objects along **one "axis"** at each level.

**Example:**
```
Vehicle → LandVehicle vs WaterVehicle
         → Car/Truck    vs Yacht/Speedboat

Where does AmphibiousVehicle fit? It's BOTH!
```

**Can't anticipate all combinations** when designing hierarchy initially.

**Solution:** Use composition instead.

[#game-objects](#) [#object-centric](#) [#advanced](#)

## Static Element Optimization

What optimizations are possible for static game elements?

%

**Optimizations:**
- Vertices specified in **world space** (no transformation needed)
- **Precomputed lighting** (vertex lighting, light maps, shadow maps)
- Static **ambient occlusion**
- **Virtually anything can be precomputed** for static objects

**Why possible:** Static objects don't move, so many calculations can be done once at build time.

[#game-objects](#) [#optimization](#) [#technical](#)

## Object-Centric vs Property-Centric

Compare object-centric and property-centric architectures.

%

**Object-Centric:**
- Each object is class instance
- Attributes/behaviors encapsulated in class
- Game world = collection of objects

**Property-Centric:**
- Each object is unique ID
- Properties in tables keyed by ID
- Like relational database
- **More cache-friendly**

[#game-objects](#) [#advanced](#)
