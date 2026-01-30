# Episode 6: Hardware Components

## Memory Hierarchy

List the memory hierarchy from fastest to slowest.

%

1. **Registers** (Fastest, tiniest)
2. **L1 Cache**
3. **L2 Cache**
4. **L3 Cache**
5. **Main Memory / RAM**
6. **Local Storage** (SSD/HDD)
7. **Remote Storage** (Network/Cloud, slowest)

**Trade-off:** Price vs Speed vs Capacity

[#hardware](#) [#memory](#) [#basic](#)

## Cache Hit vs Miss

What is the difference between a cache hit and a cache miss?

%

**Cache Hit:**
- Data is **already in cache**
- Can be accessed quickly
- Good performance

**Cache Miss:**
- Data is **not in cache**
- Must be loaded from RAM
- **Stalls the CPU** (hundreds of cycles wasted)
- Significant performance penalty

**Goal:** Maximize hits, minimize misses

[#hardware](#) [#cache](#) [#basic](#)

## Cache Lines

What are cache lines and why are they important?

%

**Cache Lines:** Cache operates on **chunks of data** (typically 64 bytes), not single bytes.

**Why Important:**
- When you request 1 byte, **entire cache line is loaded**
- **Reads data in advance** → possible future cache hits
- Exploits **spatial locality** (adjacent data likely accessed together)

**Alignment:** Cache handles only aligned memory addresses (mod cache line size)

[#hardware](#) [#cache](#) [#technical](#)

## Memory Access Latency

Compare access latency for different memory levels (4.0 GHz CPU).

%

**One clock cycle = 0.25ns**

- **Register:** Instant
- **L1 cache:** ~0.5ns (2 cycles)
- **L2 cache:** ~7ns (28 cycles)
- **RAM:** ~100ns (400 cycles)
- **Disk seek:** ~10,000,000ns

**Key:** RAM is **200x slower** than L1. Disk is **100,000x slower** than RAM.

[#hardware](#) [#memory](#) [#technical](#)

## Why Cache is Fast

Why is cache memory faster than RAM?

%

**Two reasons:**

1. Uses the **fastest, most expensive technology** available (SRAM vs DRAM)
2. Physically located **close to the CPU core** (on the die)

This combination makes cache 200x faster than RAM, but also much more expensive and smaller.

[#hardware](#) [#cache](#) [#technical](#)

## CPU vs GPU Architecture

What are the fundamental architectural differences between CPU and GPU?

%

**CPU:**
- **Few powerful cores** (4-16 typically)
- Optimized for **serial processing**
- Good at **branching logic** (if/else, loops)
- Latency-oriented

**GPU:**
- **Thousands of weaker cores**
- Optimized for **massive parallelism**
- **SIMD:** Single Instruction, Multiple Data
- **Throughput-oriented** (graphics, math)

**Summary:** CPU does few things fast; GPU does many things simultaneously

[#hardware](#) [#cpu-gpu](#) [#basic](#)

## Multilevel Caches

What are L1, L2, and L3 caches?

%

**L1 Cache:**
- Smallest, fastest
- Per-core (each core has own L1)

**L2 Cache:**
- Larger, slower than L1
- Often per-core

**L3 Cache:**
- Largest, slowest of the caches
- Shared across all cores

**Miss Cascade:** L1 miss → Check L2 → L2 miss → Check L3 → L3 miss → Load from RAM (expensive!)

[#hardware](#) [#cache](#) [#technical](#)

## Cache Types

What are the two types of caches and what do they optimize?

%

**Instruction Cache:**
- Pre-loads **executable machine code**
- Speeds up instruction fetching

**Data Cache:**
- Speeds up reading/writing to **main RAM**
- Stores game data, variables, game state

**=> A game must be optimized for both!**

[#hardware](#) [#cache](#) [#technical](#)

## Spatial Locality

What is spatial locality and why does it matter for cache performance?

%

**Spatial Locality:** If you access data at address X, you'll likely access X+1, X+2, etc. soon.

**Why It Matters:**
- **Cache lines** exploit this pattern
- Loading entire cache line (not just 1 byte) gives future cache hits
- Organizing data sequentially in memory improves performance

[#hardware](#) [#cache](#) [#advanced](#)

## CPU Units

What are the three main functional units in a CPU?

%

1. **Control Unit:** Fetches, decodes, and sends instructions

2. **ALU (Arithmetic Logic Unit):** Carries out **integer math**

3. **FPU (Floating Point Unit):** Carries out **floating-point math**

[#hardware](#) [#cpu](#)

## CISC vs RISC

What is the difference between CISC and RISC architectures?

%

**CISC (Complex Instruction Set Computing):**
- Example: x86
- Instructions are complex
- Need to be decoded and converted
- More powerful per instruction

**RISC (Reduced ISC):**
- Example: ARM (mobile products)
- Instructions are simple and ready to use
- Simpler, more efficient
- Lower power consumption

[#hardware](#) [#cpu](#) [#advanced](#)

## Cache Miss Impact

Why is a cache miss expensive?

%

Cache miss **stalls the CPU** for hundreds of cycles:

**Example (4.0 GHz CPU):**
- L1 cache hit: ~2 cycles
- RAM access (cache miss): ~400 cycles

**Impact:**
- CPU must **wait** for data from RAM
- **200x slower** than L1 hit
- Hundreds of cycles wasted doing nothing

This is why cache optimization is critical for game performance.

[#hardware](#) [#cache](#) [#technical](#)

## Typical Bottlenecks

What are typical hardware bottlenecks in game performance?

%

1. **Memory access latency** (slow RAM access)
2. **Cache misses** (loading from RAM frequently)
3. **Multicore synchronization** (thread coordination overhead)
4. **CPU ↔ GPU communication** (bus bandwidth limits)
5. **Instruction dependencies** (waiting for previous results)
6. **Memory size requirements** (not enough RAM/VRAM)

[#hardware](#) [#performance](#) [#advanced](#)

## CPU Design Philosophy

What is the main design philosophy of modern CPUs?

%

**Minimizing idle time**

**Techniques:**
- Caches (reduce RAM access)
- Instruction pipeline (parallel instruction processing)
- Multiple ALUs/FPUs (parallel execution)
- Branch prediction (guess future branches)
- Speculative execution (execute ahead of time)

All aimed at keeping the CPU cores busy and productive.

[#hardware](#) [#cpu](#) [#technical](#)

## Registers

What are CPU registers and what determines their importance?

%

**Registers:** Small, super-fast storage **inside the CPU**

**Characteristics:**
- Fastest memory available (instant access)
- Used for arithmetic, manipulation, testing
- **Register size** determines data width (32-bit vs 64-bit)

**Types:** address, data, program counter, accumulator, general purpose, floating-point, vector, etc.

**Architecture dependent:** x86, x86_64, PowerPC, ARM have different register sets

[#hardware](#) [#cpu](#) [#technical](#)

## SIMD

What does SIMD mean in GPU context?

%

**SIMD** = Single Instruction, Multiple Data

**Definition:** Performing the **same operation on multiple data points simultaneously**

**GPU Usage:**
- Thousands of cores execute the same instruction
- On different data (different pixels, vertices, etc.)
- Massively parallel processing
- Perfect for graphics (same shader on many pixels)

[#hardware](#) [#gpu](#) [#technical](#)

## Cache Alignment

Why does cache alignment matter?

%

Cache can only handle **aligned memory addresses** (mod cache line size).

**Problem with Misalignment:**
- Data can span **multiple cache lines**
- Requires loading **2 cache lines** instead of 1
- Performance hit

**Solution:**
- Align data structures to cache line boundaries
- Pad structures if necessary

[#hardware](#) [#cache](#) [#advanced](#)

## Memory Hierarchy Trade-off

What is the fundamental trade-off in the memory hierarchy?

%

**Price vs Speed vs Capacity**

**Fast memory:**
- Super expensive
- Tiny capacity
- Close to CPU

**Slow memory:**
- Cheap
- Large capacity
- Far from CPU

**Middle ground (RAM):**
- Reasonably priced
- Average capacity
- Average speed

Can't have all three (fast, cheap, large) - must choose 2.

[#hardware](#) [#memory](#) [#basic](#)

## Clock Rate

What is clock rate and what does it measure?

%

**Clock Rate:** Number of pulses per second generated by oscillator

**Example:** 4.0 GHz = 4 billion cycles per second

**Purpose:** Sets the tempo for the processor

**One cycle at 4.0 GHz = 0.25 nanoseconds**

Higher clock rate = faster processor (but also more power/heat)

[#hardware](#) [#cpu](#) [#basic](#)

## Why Optimize for Cache?

Why must games be optimized for both instruction and data caches?

%

**Instruction Cache:** Pre-loads executable code
- Speeds up fetching game logic, engine code

**Data Cache:** Speeds up RAM access
- Stores game state, variables, object data

**Cache miss in either:**
- **Stalls CPU** for hundreds of cycles
- Significant performance impact
- 60 FPS = only 16.67ms per frame!

**=> Missing cache means dropped frames**

[#hardware](#) [#cache](#) [#performance](#) [#advanced](#)
