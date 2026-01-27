# Exam Summary: Theory of Game Development

**Exam Format:**
- **Duration:** 60 Minutes
- **Aids:** 1 single-sided DIN A4 cheat sheet (handwritten)
- **Note:** Read questions carefully. Sometimes options can be picked.

---

## 1. Game Genres
*Source: ToGD_01*

**Conceptual Clarification:**
- Genres are categorized by **gameplay interaction** and **challenges** (rules, goals, obstacles), NOT by visual style or narrative (unlike books/movies).

**Key Examples & Characteristics:**
- **FPS (First Person Shooter):**
    - *Gameplay:* Combat-focused, 3D environment, multiplayer essential.
    - *Tech:* High rendering demands (optimizations like culling, portals), responsive camera, complex AI/Animation.
- **RTS (Real-Time Strategy):**
    - *Gameplay:* Indirect control, resource management, tactical decisions.
    - *Tech:* Many low-res units, pathfinding (AI) is critical, grid-based worlds often used.
- **RPG (Role Playing Game):**
    - *Gameplay:* Progression (XP/Levels), inventory/loot, story-heavy.
    - *Tech:* Large worlds (streaming), complex math for combat/stats, database-like state management.
- **MMOG (Massively Multiplayer):**
    - *Tech:* Server battery (authoritative state), huge user base, lower client graphics fidelity to accommodate scale.

---

## 2. History of Video Games
*Source: ToGD_02*

**Origins:**
- **The Brown Box (1966):** Prototype by **Ralph Baer** (The "Father of Video Games"). First home video game console concept.
- **Arcade Era:** Gaming became popular through Arcade Halls before moving to home hardware (affordability shift).

**The Crash:**
- **Video Game Crash of 1983:**
    - Caused by market oversaturation of low-quality games (e.g., E.T.) and loss of consumer confidence.
    - *Exam Question:* Can this happen again? (Consider mobile markets, GenAI flooding).

---

## 3. Developer & Publisher
*Source: ToGD_03*

**Types of Developers:**
- **First-Party:** Owned directly by the platform holder (e.g., Naughty Dog -> Sony, Nintendo EPD).
- **Second-Party:** Independent but exclusive/funded by platform holder (e.g., Game Freak).
- **Third-Party:** Independent, multi-platform (e.g., CD Projekt Red, Ubisoft).
- **Indie:** Small, self-published, full creative freedom but higher risk.

**Publisher Roles:**
- **Finance:** Pays for development (milestone-based advances).
- **Marketing:** Advertising, PR, Market research.
- **Risk Management:** Producers monitor progress.
- **Contracts:**
    - Publishers typically own the **IP** and **Utilization Rights**.
    - If a dev misses milestones: Payments delayed/reduced.
    - If canceled: Publisher owns what exists (cannot simple "rugpull").

---

## 4. Games Business
*Source: ToGD_04*

**Monetization Models:**
- **Premium:** Initial purchase (Pay2Play).
- **F2P (Free to Play):** Microtransactions.
- **Subscription:** Monthly fee (MMOs).
- **Crowdfunding/Early Access:** Funding development directly from players.

**F2P Monetization Tricks (Important):**
- **Premium Currencies:** Obscure real money value.
- **Artificial Scarcity:** "Limited time offers".
- **Reward Removal:** Threat of losing progress/items to induce spending.
- **Pay-to-Win:** Selling gameplay advantages.

---

## 5. Youth Protection (Jugendschutz)
*Source: ToGD_05*

**Legal Framework (Germany):**
- **Basic Law (Grundgesetz Art. 5):** "There shall be no censorship" (but limited by youth protection).
- **JuSchG (Children and Young Persons Protection Act):** Regulates sales/access.
- **BzKJ (Federal Agency):** Indexes harmful media.
- **StGB (Criminal Code):** Bans illegal content (e.g., swastikas used to be banned, now "social adequacy" applies).

**USK Levels (Labels):**
- **0 (White):** All ages.
- **6 (Yellow):** 6+.
- **12 (Green):** 12+.
- **16 (Blue):** 16+.
- **18 (Red):** Adults only (No youth rating).

**Indexing (The "Index"):**
- **List A:** Cannot be advertised/sold to minors, but legal for adults.
- **List B:** Criminal content (likely confiscated/banned).
- *Note:* To avoid indexing/banning, developers effectively "censor" or "cut" games (e.g., changing blood color, removing limbs).

---

## 6. Hardware Components
*Source: ToGD_06*

**Memory Hierarchy (Crucial):**
1.  **Registers** (Fastest, Tiny, inside CPU)
2.  **L1 / L2 / L3 Cache** (SRAM, Very fast)
3.  **Main Memory / RAM** (DRAM, Fast)
4.  **Local Storage** (SSD/HDD, Slow)
5.  **Remote Storage** (Network/Cloud, Slowest)
    *Trade-off:* Price vs. Speed vs. Capacity.

**Cache Mechanics:**
- **Cache Hit:** Data found in cache (Fast).
- **Cache Miss:** Data not found, must fetch from RAM (Slow, stalls CPU).
- **Cache Lines:** Data is loaded in chunks (lines), not bytes. Spatial locality is key.

**CPU vs GPU:**
- **CPU:** Few powerful cores, optimized for serial processing and branching logic.
- **GPU:** Thousands of weaker cores, optimized for massive parallelism (SIMD) and throughput (graphics/math).

---

## 7. Human Interface Devices (HID)
*Source: ToGD_07*

**Input Handling:**
- **Polling:** Checking state every frame (simple, CPU dependent).
- **Interrupts:** Hardware signals CPU when ready (efficient, complex).
- **Deadzones:** Threshold to ignore noise from analog sticks (e.g., ignore < 10% tilt).

**Runtime concepts:**
- **Chord:** Pressing multiple buttons simultaneously.
- **Gesture:** Sequence of inputs over time (e.g., Konami code).

---

## 8. Virtual Reality (VR)
*Source: ToGD_08*

**Challenges:**
- **Motion Sickness:** Caused by **Cue Conflict Theory** (Mismatch between visual motion and inner ear/vestibular system).
- **Latency:** Must be **< 20ms** (Motion-to-Photon) to maintain presence and avoid sickness.

**Tracking:**
- **Inside-Out:** Cameras on headset track the room (e.g., Quest).
- **Outside-In:** External sensors/lighthouses track headset (e.g., Valve Index).

---

## 9. Game Engines
*Source: ToGD_09 & ToGD_10*

**Definition:**
- "Soft real-time interactive agent-based computer simulations".
- **Soft Real-time:** Missed deadline = dropped frame (not catastrophic failure like "Hard" real-time in avionics).

**Architecture Layers:**
1.  **Platform Layer:** OS, Drivers, SDKs.
2.  **Core Systems:** Memory, Math.
3.  **Resource Manager:** Loading assets.
4.  **Rendering/Audio/Physics:** Subsystems.
5.  **Gameplay:** Game-specific logic (**No Math/Code required for exam, just conceptual**).

---

## 10. Game Objects
*Source: ToGD_11*

**Categories:**
- **Static:** Background, branding, terrain (Optimized, pre-computed).
- **Dynamic:** Actors, movable items (CPU intensive).

**Architectures:**
- **Object-Centric (Inheritance):** Deep class hierarchies (e.g., `Car` extends `Vehicle` extends `Actor`). Can lead to "Deadly Diamond" or "Bubble-Up" issues.
- **Property/Component-Centric (Composition):** GameObject is a container of Components (Health, Render, Physics). Flexible and data-oriented.

---

## 11. Rendering
*Source: ToGD_13*

**Pipeline Concepts:**
- **Tessellation:** Dividing geometry into smaller polygons for higher detail close-up.
- **Z-Buffer / Depth Buffer:** Stores depth info per pixel to determine visibility (what is in front of what).
- **Illumination:**
    - *Local:* Only direct light (fast).
    - *Global:* Bounces/indirect light (slow, realistic).
