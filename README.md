# Theory of Game Development - Lecture Slides

This repository contains transcribed lecture slides from the "Theory of Game Development" course, converted from PDF format to structured Markdown for easier reading and reference.

## Course Overview

The course provides a comprehensive introduction to game development theory, covering business aspects, technical foundations, hardware architecture, and rendering systems. All slides have been transcribed from the original PDF lecture materials.

## Lecture Topics

### Episode 1: Game Genres
**File:** `ToGD_01_Game_Genres.md` | **Content:** ~30 slides

Explores the classification and categorization of video games, including:
- Genre classification approaches and challenges
- Major game genres (Action, Adventure, RPG, Strategy, Simulation, Sports, etc.)
- Genre hybrids and evolution
- Platform-specific considerations

### Episode 2: History of Video Games
**File:** `ToGD_02_History_of_Video_Games.md` | **Content:** ~40 slides

Chronicles the evolution of video games from inception to modern era:
- Early beginnings (1950s-1970s): Tennis for Two, Spacewar!, Pong
- The golden age of arcade games
- Console generations (Atari, Nintendo, PlayStation, Xbox)
- PC gaming evolution
- Modern gaming trends and indie revolution

### Episode 3: Developer and Publisher
**File:** `ToGD_03_Developer_and_Publisher.md` | **Content:** ~25 slides

Examines the organizational structure of the game industry:
- Roles of developers vs publishers
- Game development team structure and roles
- Development models (First-party, second-party, third-party, indie)
- Publisher responsibilities and distribution
- Industry relationships and contracts

### Episode 4: Games Business
**File:** `ToGD_04_Games_Business.md` | **Content:** ~35 slides

Covers the business and economic aspects of game development:
- Game development costs and budgets
- Revenue models (retail, F2P, subscriptions, DLC, microtransactions)
- Marketing and distribution strategies
- Market analysis and player demographics
- Success metrics and KPIs
- Industry trends and market size

### Episode 5: Youth Protection
**File:** `ToGD_05_Youth_Protection.md` | **Content:** ~28 slides

Discusses age ratings and content regulation:
- Content rating systems (ESRB, PEGI, USK, etc.)
- Rating criteria and categories
- Violence, language, and mature content guidelines
- Legal requirements and enforcement
- Parental controls and responsibility
- Industry self-regulation

### Episode 6: Hardware Components
**File:** `ToGD_06_Hardware_Components.md` | **Content:** ~32 slides

Provides technical overview of gaming hardware:
- CPU architecture and performance
- GPU fundamentals and graphics processing
- Memory hierarchy (RAM, VRAM, cache)
- Storage systems (HDD, SSD, optical media)
- Console architecture (PlayStation, Xbox, Nintendo)
- PC gaming hardware considerations
- Performance bottlenecks and optimization

### Episode 7: Human Interface Devices
**File:** `ToGD_07_Human_Interface_Devices.md` | **Content:** ~26 slides

Explores input devices and interaction methods:
- Controllers and gamepads (evolution and design)
- Keyboard and mouse for gaming
- Touch interfaces and mobile controls
- Motion controls (Kinect, PlayStation Move, Wii Remote)
- Specialized peripherals (racing wheels, flight sticks, arcade sticks)
- Haptic feedback and force feedback
- Accessibility considerations

### Episode 8: Virtual Reality
**File:** `ToGD_08_Virtual_Reality.md` | **Content:** ~35 slides

Deep dive into VR technology and development:
- **Presence and immersion** concepts
- **Simulation sickness** causes and mitigation
- **Frame rate and latency** requirements (motion-to-photon <20ms)
- **Hardware setup:**
  - Display technology (OLED vs TFT)
  - Optical systems and lens distortion
  - Head tracking (rotational and positional, 6DOF)
  - Inside-out vs outside-in tracking
  - Eye tracking and foveated rendering
- **Optimization techniques:**
  - Low persistence displays
  - Dynamic motion prediction
  - Hidden area mesh / stencil rejection
  - Multi-resolution shading
  - Adaptive quality
  - Queue-ahead / running start
- **Advanced techniques:**
  - Late-latching
  - Timewarp and asynchronous timewarp
  - GPU preemption

### Episode 9: Game Engines - Part 1
**File:** `ToGD_09_Game_Engines_1.md` | **Content:** ~30 slides

Introduction to game engine architecture:
- Game engine definition and components
- Engine subsystems overview
- Major commercial engines (Unity, Unreal, Godot, CryEngine)
- Proprietary vs licensed engines
- Engine selection criteria
- Middleware and third-party libraries
- Tools and asset pipelines

### Episode 10: Game Engines - Part 2
**File:** `ToGD_10_Game_Engines_2.md` | **Content:** ~17 slides

Focuses on the game loop and multithreading:
- **The main game loop** architecture
- **Game loop styles:**
  - Windows message pumps
  - Callback-driven frameworks
  - Event-based updating
- **Time management:**
  - Frame rate and time deltas (Δt)
  - Explicit Euler integration (Δx = v × Δt)
  - CPU-dependent vs CPU-independent games
  - Running average and frame rate governing
- **Multiprocessor game loops:**
  - One thread per subsystem (task parallelism)
  - Scatter/gather (fork/join) patterns (data parallelism)
  - Job systems with worker threads
  - Advanced considerations (coroutines, synchronization, profiling)

### Episode 11: Game Objects
**File:** `ToGD_11_Game_Objects.md` | **Content:** ~28 slides

Explores game object design patterns and architectures:
- **Static vs dynamic elements** in game worlds
- **Game state** and object types vs instances
- **Tool-side vs runtime object models**
- **Runtime architectures:**
  - **Object-centric approaches:**
    - Monolithic class hierarchies (problems and solutions)
    - Multiple inheritance and the "deadly diamond"
    - Mix-in classes
    - Bubble-up effect
    - Composition over inheritance
    - Component-based design
  - **Property-centric approaches:**
    - Properties as data tables keyed by object ID
    - Behavior via property classes vs scripts
    - Pros and cons (memory efficiency, cache-friendliness, debugging challenges)
- **Modern high-performance models:**
  - Data Oriented Design (DOD)
  - Entity Component Systems (ECS)
- **Special purpose game objects** (triggers, cameras, timers, splines)

### Episode 13: Rendering
**File:** `ToGD_13_Rendering.md` | **Content:** ~40 slides

Comprehensive coverage of 3D rendering fundamentals:

- **Foundations:**
  - Depth-buffered triangle rasterization
  - Scene description (opaque, transparent, translucent)

- **Triangle meshes:**
  - Why triangles (planar, stable under transforms)
  - Tessellation and LOD systems
  - Winding order, triangle lists, strips, and fans

- **Coordinate spaces:**
  - Model space, world space, view space, screen space
  - Mesh instancing and transformations

- **Surface properties:**
  - **Vertex attributes:** position, normal, tangent, color, texture coordinates, skinning weights
  - **Light-object interactions:** absorption, reflection, transmission, diffraction
  - **Textures:** diffuse/albedo, normal maps, gloss maps, environment maps
  - **Texture mapping:** coordinates, addressing modes (wrap, clamp, mirror)
  - **Mipmapping and filtering:** nearest neighbor, bilinear, trilinear, anisotropic

- **Illumination models:**
  - **Phong model:** ambient + diffuse + specular terms
  - **Light sources:** static, ambient, directional, point, spot, area, emissive
  - Local vs global illumination

- **Virtual camera:**
  - Perspective and orthographic projections
  - Homogeneous clip space
  - Rasterization and fragments
  - Depth buffering (z-buffering, z-fighting, w-buffering)

- **Rendering pipeline:**
  - **High-level stages:** Tools → ACP → Application → Geometry Processing → Rasterization
  - **GPU pipeline details:**
    - Vertex shader (programmable)
    - Geometry shader (programmable)
    - Stream output (optional)
    - Clipping (configurable)
    - Screen mapping (fixed)
    - Triangle setup and traversal (fixed)
    - Early z-test (configurable)
    - Pixel shader (programmable)
    - Merge/ROP (configurable)
  - **Antialiasing:** SSAA, MSAA, CSAA, MLAA/FXAA, SMAA
  - **Application stage:** visibility determination, geometry submission, z-prepass, scene graphs (quadtree, octree, BSP)

- **Advanced lighting:**
  - **Image-based lighting:** normal mapping, bump mapping, parallax mapping, displacement mapping
  - **Environment mapping:** spherical and cubic
  - **HDR lighting and tone mapping**
  - **Global illumination:** shadow rendering, ambient occlusion, reflections, caustics, subsurface scattering
  - **Deferred rendering and G-buffers**
  - **Physically Based Rendering (PBR):** albedo, metallic, roughness

- **Visual effects:**
  - Particle effects
  - Decals
  - Skies (dome/box)
  - Terrain (height fields, dynamic tessellation)
  - Water rendering
  - Overlays (HUD, UI)
  - Text rendering (glyph atlas)
  - Full-screen post effects (motion blur, depth of field, vignette, colorization)

## Missing Episodes

**Episode 12** is not present in the original course materials.

## Total Content

- **12 lecture episodes** covering approximately **330+ slides**
- Topics range from business and historical context to deep technical implementations
- Comprehensive coverage of both high-level concepts and low-level technical details
- Includes references to industry examples, tools, and modern game engines

## Format

All slides have been transcribed to Markdown with:
- Preserved hierarchical structure
- Image descriptions in place of visual content
- Maintained bullet point organization
- Complete source citations and references
- Consistent formatting across all documents

## Usage

These markdown files can be used for:
- Study and exam preparation
- Quick reference during game development
- Understanding game development fundamentals
- Exploring specific topics in depth

## Creating Flashcards with MDAnki

This repository is structured to work with [MDAnki](https://github.com/ashlinchak/mdanki), a tool that converts Markdown files to Anki flashcard decks.

### Installation

```bash
npm install -g mdanki
```

### Card Structure

MDAnki expects flashcards in the following formats:

**Simple Q&A (using `##` headings):**
```markdown
## What is a game engine?

A software framework designed for the creation and development of video games.
It provides reusable components like rendering, physics, and input handling.
```

**Multi-line questions (using `%` separator):**
```markdown
## SIMD

What does this acronym stand for and what is its purpose in game development?

%

Single Instruction, Multiple Data - a parallel computing technique that allows
processors to perform the same operation on multiple data points simultaneously,
commonly used for vector and matrix operations in game engines.
```

**Adding tags:**
```markdown
## What is depth buffering?

A technique to determine which objects are visible by storing depth values
for each pixel to prevent rendering objects behind other objects.

[#rendering](#) [#graphics](#) [#3d](#)
```

### Converting to Anki

**Convert a single lecture:**
```bash
mdanki slides/ToGD_01_Game_Genres.md decks/game_genres.apkg
```

**Convert all lectures:**
```bash
mdanki slides/ decks/theory_of_game_dev.apkg --deck "Theory of Game Development"
```

**Using custom styling:**
```bash
mdanki slides/ decks/theory_of_game_dev.apkg --config anki-config.json
```

### Tips for Creating Good Flashcards

1. **Keep questions focused** - Each card should test one concept
2. **Use the `%` separator** for questions that need context or setup
3. **Add tags** to organize by topic (e.g., `[#rendering]`, `[#VR]`, `[#business]`)
4. **Include code examples** with syntax highlighting:
   ```cpp
   // Code will be syntax highlighted in Anki
   Vector3 position = transform.position;
   ```
5. **Use images** by referencing image files:
   ```markdown
   ![GPU Pipeline Diagram](resources/gpu_pipeline.png)
   ```

### Recommended Flashcard Topics

Based on the lecture content, consider creating flashcards for:
- **Terminology and definitions** (game genres, technical terms)
- **Hardware specifications** (VR latency requirements, GPU architectures)
- **Algorithms and formulas** (Euler integration, Phong lighting model)
- **Architectural patterns** (ECS, component-based design, game loop styles)
- **Industry knowledge** (rating systems, business models, development roles)

---

*Transcribed from Theory of Game Development lecture slides*

## Disclaimer & Copyright

**Important Note:** The content within this repository consists of transcribed lecture slides and derived study materials (flashcards) from the "Theory of Game Development" course.

- **Academic Use Only:** This material is intended solely for personal study and academic purposes.
- **Copyright:** All original lecture content, slide designs, and intellectual property belong to the original authors and the university.
- **No Ownership Claim:** This repository does not claim ownership of the original material. It serves only as a text-based transcription for accessibility and study aids.
- **Not for Commercial Use:** Do not use, distribute, or sell this material for commercial purposes.
