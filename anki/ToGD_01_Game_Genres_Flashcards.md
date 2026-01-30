# Episode 1: Game Genres

## What defines a video game genre?

Video game genres are categorized based on their **gameplay interaction** and **challenges** (rules, goals, obstacles), rather than visual style or narrative content like in books or movies.

[#genres](#) [#basic](#)

## FPS Gameplay Characteristics

What are the primary gameplay characteristics of First Person Shooters?

%

- First-person perspective
- 3D environment (often hyper-realistic)
- Combat is the primary design element (gun/projectile-based)
- Wide range of powerful hand-held weaponry
- World traversal (historically corridor-based, now large outdoor environments with vehicles)
- Multiplayer gaming is often essential (deathmatch, capture the flag, eSports)

[#genres](#) [#fps](#)

## FPS Technical Requirements

What are the key technological challenges in developing FPS games?

%

- **Extremely high hardware demands** - very challenging to build
- **Efficient rendering** of large 3D virtual worlds:
  - Highly optimized rendering engine
  - Space partitioning
  - Portal-based rendering
  - Various culling mechanisms
- **Very responsive camera** and aiming controls
- **High-fidelity animations** of arms, guns, and NPCs
- **High-fidelity AI** for non-player characters
- **Small-scale multiplayer** capabilities (typically up to 64 players)

[#genres](#) [#fps](#) [#technical](#)

## Platformer Core Mechanic

What is the core gameplay element in platformer games and what technical demands does it create?

%

**Core Mechanic**: Jumping is the fundamental gameplay element.

**Technical Demands**:
- High demands on player dexterity
- Complex camera mechanics ("intelligent" follow-camera)
- Extended character collision system (standing on narrow platforms, grabbing ropes/ladders)
- High-fidelity full-body animations with complex blending

[#genres](#) [#platformer](#)

## Racing Game Technology

What are the primary technological characteristics of racing games?

%

- **Detailed vehicle graphics**: High polygon counts, high-res textures, damage/contamination models
- **Complex physics simulation**: Friction, centrifugal force, bounce, crashes, wind, slipstream
- **Track rendering**: Level of Detail (LOD) systems, sector-based partitioning
- **Weather effects**: Rain, snow, sandstorms affecting visuals and physics
- **Complex AI**: Opponent AI is one of the toughest challenges in game AI
- **Sophisticated camera collision detection**

[#genres](#) [#racing](#) [#technical](#)

## Fighting Game Characteristics

What characterizes Fighting Games from both gameplay and technical perspectives?

%

**Gameplay**:
- Two humanoid characters in close-range combat
- Complex control schemes requiring mastery of blocking, counter-attacking, combos
- Specific button combinations execute special attacks
- Very restricted arena/ring movement

**Technical**:
- Very detailed high-definition character models
- High-fidelity animations
- Accurate hit detection (body-part specific)
- Often **fixed frame rate** tied to gameplay mechanics (windup/counter frames)
- Static backgrounds (no need for culling or streaming)

[#genres](#) [#fighting](#)

## RPG Gameplay Elements

What are the core gameplay elements that define Role Playing Games?

%

- **Immersive role**: Player controls protagonist immersed in fictional world
- **Story-heavy**: Highly developed narrative divided into quests
- **Items and Inventory**: Finding loot, collecting equipment (weapons, armor, clothing)
- **Progression system**: Experience points (XP) and levels
- **Character development**: Gaining new skills, weapons, magic (positive feedback cycle)
- **Complex combat**: Real-time or turn-based

[#genres](#) [#rpg](#)

## RPG Technical Challenges

What are the key technical characteristics and challenges of RPG games?

%

- **Extremely large game worlds**: Require subdivision into areas and streaming
- **Complex combat logic**:
  - Large set of attributes and dependencies
  - Mathematical equations determine battle outcomes
  - Requires good random number generator
- **Extensive dialogue system**: Large number of text lines and speech samples
- **Sophisticated AI** for party members and enemies
- **Challenging save system**: Must serialize entire game world (infinite possible states)
- **Database-like state management** required

[#genres](#) [#rpg](#) [#technical](#)

## RTS Gameplay

What defines Real-Time Strategy games from a gameplay perspective?

%

- **Real-time**: Does not progress incrementally in turns
- **War theme**: Typically commanding armies to overwhelm enemies
- **Indirect control**: Click and drag to select units, give orders
- **Construction**: Ability to build new units and structures
- **Resource management**: Gathering and investment (scarce resources limit construction)
- **Research and development** systems
- **Multiplayer**: Often essential, common in eSports

[#genres](#) [#rts](#)

## RTS Technical Requirements

What are the critical technical characteristics of RTS games?

%

- **Low-res units**: Each unit relatively low-resolution to support large numbers
- **High AI demands**: (CRITICAL)
  - Steering behaviors and **pathfinding** for multiple units
  - Avoidance algorithms
  - Tactical decisions and strategic planning
- **Grid-based world**: For proper alignment and optimized rendering/AI
- **Desktop-like input**: Complex mouse input and demanding UIs
- **Orthographic rendering** (modern games use perspective projection)

[#genres](#) [#rts](#) [#technical](#)

## Why are RTS pathfinding and AI critical?

RTS games require pathfinding for **multiple units simultaneously** with avoidance algorithms, tactical decisions, and strategic planning. This is one of the most demanding AI challenges in game development because units must navigate cooperatively without blocking each other while executing complex tactical maneuvers.

[#genres](#) [#rts](#) [#technical](#)

## MMOG Definition

What defines a Massively Multiplayer Online Game (MMOG)?

%

**Definition**: Any game that supports **huge numbers of simultaneous players**, usually all playing in one very large, **persistent virtual world**.

**Sub-genres**: MMORPG, MMORTS, MMOFPS

**Key aspect**: Server battery maintaining **authoritative state** of the game world.

[#genres](#) [#mmog](#) [#basic](#)

## MMOG Technical Infrastructure

What are the key technical characteristics of MMOG architecture?

%

**Server Battery** (at the heart):
- Maintaining **authoritative state** of game world
- User sign-in/sign-out management
- Communication services
- Payment system (billing, microtransactions)
- Statistics and data evaluation
- User database

**Client Characteristics**:
- **Lower graphics fidelity** than non-MMO counterparts
- Reasons: Huge world sizes, large user counts, deliberately low hardware requirements

[#genres](#) [#mmog](#) [#technical](#)

## Why is MMOG graphics fidelity lower?

MMOG graphics fidelity is almost always lower than non-massively multiplayer counterparts due to:

1. **Huge world sizes** requiring extensive streaming
2. **Large numbers of supported users** (server/client bandwidth)
3. **Deliberately keeping hardware requirements low** to maximize player base

[#genres](#) [#mmog](#) [#technical](#)

## Genre vs Film/Book Classification

How does video game genre classification differ from film or book genres?

%

**Video Games**: Categorized by **gameplay interaction** and **challenges** (rules, goals, obstacles)

**Films/Books**: Categorized by **visual style**, **narrative themes**, and **setting**

This is because games are fundamentally about how you interact with the system, while films/books are about the story being told.

[#genres](#) [#basic](#)

## FPS Rendering Optimizations

What rendering optimizations are critical for FPS games?

%

- **Space partitioning**: Dividing the world into manageable sections
- **Portal-based rendering**: Only rendering what's visible through portals/doorways
- **Culling mechanisms**:
  - Frustum culling (outside view)
  - Occlusion culling (behind objects)
  - Backface culling (facing away)

These are necessary because FPS games render large, complex 3D environments in real-time at high frame rates.

[#genres](#) [#fps](#) [#rendering](#) [#technical](#)

## Platformer Camera Challenges

What makes camera mechanics particularly complex in platformer/third-person games?

%

- **"Intelligent" camera** that stays focused on the action
- **Player-controlled rotation** while following the avatar
- **Collision system** to avoid clipping through foreground and background geometry
- Must balance between giving player control and automatically framing the action properly

[#genres](#) [#platformer](#) [#technical](#)

## Fighting Game Frame Rate

Why do fighting games often use a fixed frame rate?

%

Fighting games often tie **gameplay mechanics to the frame rate**. This includes:
- **Windup frames**: How long it takes for an attack to start
- **Counter frames**: Windows of opportunity for counterattacks
- **Animation timing**: Precise timing for combos and special moves

Fixed frame rate ensures consistent, competitive gameplay where timing is predictable and fair.

[#genres](#) [#fighting](#) [#technical](#)

## RPG Positive Feedback Cycle

What is the "positive feedback cycle" in RPG progression systems?

%

Characters gain **experience points (XP)** which lead to **levels**, which grant:
- New skills
- Better weapons
- More powerful magic

This makes the character stronger, allowing them to defeat tougher enemies, which gives more XP, continuing the cycle. This creates a sense of progression and growth throughout the game.

[#genres](#) [#rpg](#)

## RPG Save System Challenge

Why is saving game progress particularly challenging in RPG games?

%

RPGs have an **infinite number of possible states** because:
- Large open worlds with many areas
- Extensive inventory systems
- Complex quest states and branching narratives
- Multiple character stats and relationships
- NPC positions and states

This requires **serialization of the entire game world**, not just player position and simple variables.

[#genres](#) [#rpg](#) [#technical](#)

## RTS Grid-Based Worlds

Why do RTS games typically use grid-based worlds?

%

Grid-based worlds provide:
- **Proper alignment** of units and buildings (they snap to grid)
- **Optimized rendering**: Easier to partition and cull
- **Optimized AI**: Pathfinding algorithms work efficiently on grids
- **Clear spatial relationships**: Players can easily understand unit positioning and movement

[#genres](#) [#rts](#) [#technical](#)

## MMOG Authoritative State

What does "authoritative state" mean in MMOG architecture?

%

The **server** maintains the **authoritative state** - the "true" state of the game world. This means:
- The server, not clients, has the final say on what happens
- Prevents cheating (clients can't modify game state directly)
- Ensures all players see a consistent world
- Server validates all player actions before applying them

This is critical for fair multiplayer and preventing exploits.

[#genres](#) [#mmog](#) [#technical](#)

## Genre Example: FPS vs RPG Tech

Compare the primary technical challenges of FPS versus RPG games.

%

**FPS**:
- **Rendering optimization** (culling, portals, space partitioning)
- **Responsive controls** and camera
- **High-fidelity animation** and AI
- Focus on real-time performance

**RPG**:
- **World streaming** (extremely large worlds)
- **Complex math** for combat and stats
- **Save system** (serializing infinite states)
- **Database-like state management**
- Focus on content scale and complexity

[#genres](#) [#fps](#) [#rpg](#) [#technical](#) [#advanced](#)

## MMOG Social Aspects

What are the key social characteristics of MMOGs mentioned in the course?

%

- **Strong social aspects** and extensive inter-player communication
- Inter-user chat or VoIP services
- Quests often **require players to work together**
- Various external communication platforms
- **Highly addictive** - symptoms comparable to nicotine or alcohol addiction

[#genres](#) [#mmog](#)

## Racing Game AI Challenge

Why is AI particularly challenging in racing games?

%

Racing game AI is "one of the toughest challenges in the field of game AI" because:
- Opponents must navigate complex tracks at high speed
- Must appear competitive but not unfairly difficult
- Need to handle vehicle physics realistically
- Must avoid collisions while racing aggressively
- Need to adapt to player skill level for engaging races

[#genres](#) [#racing](#) [#technical](#)

## Platformer vs FPS Collision

How does collision detection differ between platformers and FPS games?

%

Platformers have **extended collision systems** compared to FPS:

**Platformer requirements**:
- Standing on narrow platforms
- Grabbing onto ropes and ladders
- Avoiding enemies and projectiles
- Full-body collision (not just capsule)

**FPS**: More forgiving player character motion, typically simpler capsule collision.

[#genres](#) [#platformer](#) [#fps](#) [#technical](#)

## Fighting Game Hit Detection

What level of detail is required for hit detection in fighting games?

%

**Body-part specific** (accurate hit detection):
- Head
- Feet
- Arms
- Torso

Different body parts may have different damage values or trigger different reactions. This precision is essential for competitive balance and satisfying combat feedback.

[#genres](#) [#fighting](#) [#technical](#)

## RPG World Streaming

Why do RPG games require streaming technology?

%

RPGs feature **extremely large game worlds** that:
- Cannot fit entirely in memory
- Require subdivision into multiple areas (often connected by portals)
- Use extensive Level of Detail (LOD) for long viewing distances

**Streaming** loads and unloads areas dynamically as the player explores, managing memory while maintaining the illusion of a seamless world.

[#genres](#) [#rpg](#) [#technical](#)

## MMOG vs Single-Player

Why do MMOG versions of genres (MMORPG, MMOFPS) have different technical requirements than their single-player counterparts?

%

**Key differences**:
- **Server infrastructure**: Battery of servers maintaining authoritative state
- **Lower graphics fidelity**: To support huge user counts and world sizes
- **Network optimization**: Bandwidth constraints for many simultaneous players
- **Persistence**: World continues to exist when player logs off
- **Social systems**: Chat, guilds, trading require additional infrastructure

The massive scale fundamentally changes the technical architecture.

[#genres](#) [#mmog](#) [#advanced](#) [#technical](#)
