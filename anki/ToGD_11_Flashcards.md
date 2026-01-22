# Episode 11: Game Objects

## Game Object Definition

What is a Game Object?

%

Any dynamic element within the game world (e.g., characters, vehicles, projectiles, triggers) that has a state (attributes) and behavior.

[#objects](#) [#architecture](#)

## Object-Centric vs. Property-Centric

What is the difference between Object-Centric and Property-Centric architectures?

%

- **Object-Centric:** Objects are classes containing all their data and behavior (OOP).
- **Property-Centric (Data-Oriented):** Objects are just IDs. Their attributes (properties) are stored in separate tables/arrays managed by systems.

[#objects](#) [#architecture](#)

## Composition vs. Inheritance

Why is Composition preferred over Inheritance for Game Objects?

%

Inheritance leads to deep, rigid class hierarchies (the "Deadly Diamond", "Bubble Up Effect") where objects inherit unnecessary baggage. Composition allows constructing objects by mixing and matching reusable components (Health, Input, Render, Physics).

[#objects](#) [#architecture](#)

## Component-Based Architecture

What is a Component-Based Architecture?

%

An architecture where a Game Object is just a container (or ID) that owns a collection of independent Components, each responsible for a specific aspect (e.g., MeshComponent, PhysicsComponent).

[#objects](#) [#architecture](#)

## ECS (Entity Component System)

What defines an ECS architecture?

%

- **Entities:** Unique IDs.
- **Components:** Pure data (structs) attached to entities.
- **Systems:** Logic that iterates over entities with specific component sets to perform updates (DOD approach).

[#objects](#) [#ecs](#)

## The Deadly Diamond

What is the "Deadly Diamond" problem in inheritance?

%

A multiple inheritance problem where a class inherits from two classes that both inherit from the same base class, leading to ambiguity and duplicate members.

[#objects](#) [#architecture](#)
