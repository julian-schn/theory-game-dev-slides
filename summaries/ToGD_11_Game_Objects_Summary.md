# Episode 11: Game Objects - Study Summary

## Overview

Game objects are the dynamic elements of a game world. Understanding different architectural approaches is essential for designing scalable game engines.

**Exam Relevance**: Focus on static vs dynamic elements, object-centric vs property-centric architectures, inheritance vs composition, and ECS (Entity Component Systems).

---

## Key Concepts

### Static vs Dynamic Elements

**Static Elements:**
- Background, terrain, buildings, roads, bridges
- Don't move or actively interact with gameplay
- Can be **optimized** (precomputed lighting, world-space vertices)
- Cheaper in terms of CPU resources

**Dynamic Elements:**
- Characters, vehicles, weapons, power-ups, collectibles
- **Game objects** - state changes over time
- More expensive (CPU intensive)
- Higher ratio → more "alive" game world

**Game State:** Current state of ALL dynamic elements combined

---

### Object-Centric Architectures

#### Inheritance-Based (Monolithic Hierarchies)

**Problems:**
1. **Deadly Diamond:** Multiple inheritance leads to duplicate base class members
2. **Bubble-Up Effect:** Features "bubble up" to root class
   - Example: Actor class in Unreal has rendering, animation, physics, audio, networking...
3. **Multidimensional Taxonomy Problem:** Can't classify along multiple axes simultaneously
   - Example: Where does AmphibiousVehicle fit in LandVehicle/WaterVehicle hierarchy?

**Solutions:**
- **Mix-In Classes:** Multiple parent classes but only one grandparent
- **Composition Over Inheritance:** Has-a instead of is-a

#### Component-Based Design (Composition)

**Concept:** GameObject is a **container of Components**

**Benefits:**
- Select only features needed
- Components decoupled from each other
- Subsystems remain distinct and well-encapsulated
- Flexible - easy to create new object types

**Example Components:**
- Transform (position, rotation)
- MeshInstance (visual)
- AnimationController (movement)
- RigidBody (physics)

---

### Property-Centric Architectures

**Concept:** Think in terms of **attributes** rather than objects

**Structure:**
- Each object has unique ID
- Properties stored in tables keyed by ID
- More like **relational database** than object model

**Example:**
```
Position Table:
- Object1 = (0, 3, 15)
- Object2 = (–12, 0, 8)

Health Table:
- Object2 = 15
```

**Behavior Implementation:**
- Property classes with hard-coded methods
- Script code for each object
- Or combination of both

**Pros:**
- More memory efficient (only store data in use)
- Easier data-driven design
- **More cache-friendly** (struct of arrays vs array of structs)

**Cons:**
- Harder to enforce property relationships
- Difficult to implement large-scale behaviors
- Trickier to debug (can't inspect all properties at once)

---

### Modern High-Performance Models

#### Data Oriented Design (DOD)
- Motivated by **efficient CPU cache usage**
- Focus on **data layout** (separating and sorting fields)
- Think about **transformations** of data
- Procedural programming style

#### Entity Component Systems (ECS)
- Entities with components of data
- **Composition over inheritance**
- Entity defined by its components, not by type
- Often combined with job systems
- Very cache-efficient

---

## Exam Focus Points

### Critical Facts to Memorize

**Static vs Dynamic:**
- **Static:** Background, optimized, cheap
- **Dynamic:** Game objects, expensive, state changes

**Object-Centric Problems:**
- **Deadly Diamond:** Multiple inheritance duplicates base class
- **Bubble-Up:** Features bubble to root class
- **Multidimensional Taxonomy:** Can't classify multiple ways

**Architectures:**
- **Object-Centric (Inheritance):** Deep hierarchies, problems
- **Object-Centric (Composition):** GameObject is container of Components
- **Property-Centric:** Database-like, tables keyed by ID

**Modern Approaches:**
- **DOD:** Data-oriented design, cache efficiency
- **ECS:** Entity Component Systems, composition over inheritance

### Potential Exam Questions

- "What is the difference between static and dynamic game elements?"
- "What is the 'Deadly Diamond' problem in multiple inheritance?"
- "What is the 'Bubble-Up Effect'?"
- "What is the difference between object-centric and property-centric architectures?"
- "What are the benefits of composition over inheritance?"
- "What is ECS (Entity Component System)?"

---

## Quick Reference

### Architecture Comparison

| Aspect | Object-Centric (Inheritance) | Object-Centric (Composition) | Property-Centric |
|--------|------------------------------|------------------------------|------------------|
| **Structure** | Deep class hierarchies | GameObject + Components | Tables keyed by ID |
| **Flexibility** | Low | High | Very High |
| **Cache** | Poor | Medium | Good |
| **Debug** | Medium | Easy | Hard |
| **Problems** | Deadly Diamond, Bubble-Up | - | Complex behaviors hard |

### Composition vs Inheritance

**Inheritance (is-a):**
- PhysicalObject **is-a** RenderableObject
- Rigid, limited

**Composition (has-a):**
- GameObject **has-a** Transform
- GameObject **has-a** RigidBody
- Flexible, modular
