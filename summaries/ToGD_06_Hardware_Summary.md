# Episode 6: Hardware Components - Study Summary

## Overview

Understanding hardware is essential for game optimization. This topic covers CPU/GPU architecture, memory hierarchy, and cache mechanics.

**Exam Relevance**: Focus on memory hierarchy, cache hits/misses, cache lines, and CPU vs GPU differences.

---

## Key Concepts

### Memory Hierarchy (CRITICAL FOR EXAM)

**From Fastest to Slowest:**

1. **Registers** (Fastest, Tiniest, inside CPU)
2. **L1 Cache** (SRAM, Very fast)
3. **L2 Cache** (SRAM, Very fast)
4. **L3 Cache** (SRAM, Fast)
5. **Main Memory / RAM** (DRAM, Fast)
6. **Local Storage** (SSD/HDD, Slow)
7. **Remote Storage** (Network/Cloud, Slowest)

**Trade-off:** Price vs. Speed vs. Capacity
- Top: Super fast, super expensive, tiny capacity
- Bottom: Slow, cheap, large capacity

---

### Access Latency (4.0 GHz CPU Example)

**One clock cycle = 0.25ns**

- **Reading from register:** Instant
- **Reading from L1 cache:** ~0.5ns (2 cycles)
- **Reading from L2 cache:** ~7ns (28 cycles)
- **Reading from RAM:** ~100ns (400 cycles)
- **Disk seek:** ~10,000,000ns (Don't even bother...)

**Key Point:** RAM is **200x slower** than L1 cache. Disk is **100,000x slower** than RAM.

---

## Cache Mechanics

### Purpose

Reduce cost of reading/writing to RAM by keeping **local copies** in high-speed cache.

**Why Cache is Faster:**
- Uses fastest, most expensive technology (SRAM)
- Physically located close to CPU core (on the die)

---

### Cache Hits and Misses (CRITICAL)

**Cache Hit:**
- Data is **already in cache**
- Can be accessed quickly
- Performance is good

**Cache Miss:**
- Data is **not in cache**
- Must be loaded from RAM
- **Stalls the CPU** (hundreds of cycles wasted)
- Performance penalty

**Goal:** Maximize cache hits, minimize cache misses

---

### Cache Lines (CRITICAL CONCEPT)

**Not single bytes, but cache lines are read:**
- Cache operates on chunks of data (typically 64 bytes)
- When you request 1 byte, entire cache line is loaded
- **Reads some data in advance** → possible future cache hit

**Spatial Locality:**
- If you access data at address X, you'll likely access X+1, X+2, etc.
- Cache lines exploit this pattern

**Cache Alignment:**
- Cache can only handle **aligned memory addresses** (mod cache line size)
- Misaligned data can span cache lines (performance hit)

---

### Multilevel Caches

**L1, L2, L3 Hierarchy:**
- **L1:** Smallest, fastest, per-core
- **L2:** Larger, slower than L1, often per-core
- **L3:** Largest, shared across cores

**Cache hits and misses occur at multiple levels:**
- L1 miss → Check L2
- L2 miss → Check L3
- L3 miss → Load from RAM (expensive!)

---

### Cache Types

**Instruction Cache:**
- Pre-loads executable machine code
- Speeds up instruction fetching

**Data Cache:**
- Speeds up reading/writing to RAM
- Stores game data, variables, etc.

**=> A game must be optimized for both!**

---

## CPU Basics

### Fundamental Concepts

**Clock Rate:**
- Number of pulses per second (e.g., 4.0 GHz)
- Sets tempo for processor

**Registers:**
- Small, super-fast storage inside CPU
- Used for arithmetic, manipulation, testing
- Size determines data width (32-bit vs 64-bit)
- Types: address, data, program counter, accumulator, general purpose, floating-point, etc.

---

### CPU Units

**Control Unit:**
- Fetches, decodes, sends instructions

**ALU (Arithmetic Logic Unit):**
- Carries out **integer math**

**FPU (Floating Point Unit):**
- Carries out **floating-point math**

---

### Design Philosophy

**Minimizing Idle Time:**
- Caches, instruction pipeline, multiple ALUs/FPUs
- Branch prediction, speculative execution

**Instruction Set Architectures:**
- **CISC (Complex Instruction Set Computing):** x86 - complex instructions, need decoding
- **RISC (Reduced ISC):** ARM - simple, ready-to-use instructions (mobile)

---

## CPU vs GPU (CRITICAL COMPARISON)

### CPU Characteristics

- **Few powerful cores** (4-16 typically)
- Optimized for **serial processing**
- Good at **branching logic** (if/else, loops)
- **General purpose**
- Each core very fast

### GPU Characteristics

- **Thousands of weaker cores** (hundreds to thousands)
- Optimized for **massive parallelism**
- **SIMD:** Single Instruction, Multiple Data
- **Throughput-oriented** (graphics, math)
- Specialized for parallel workloads

**Key Difference:**
- CPU: Few tasks done very fast
- GPU: Many tasks done simultaneously

---

## Typical Bottlenecks

Game performance is often limited by:

1. **Memory access latency** (cache misses)
2. **Cache misses** (loading from RAM)
3. **Multicore synchronization** (thread coordination)
4. **CPU ↔ GPU communication** (bus bandwidth)
5. **Instruction dependencies** (waiting for previous results)
6. **Memory size requirements** (not enough RAM/VRAM)

---

## Exam Focus Points

### Critical Facts to Memorize

**Memory Hierarchy (in order):**
1. Registers
2. L1/L2/L3 Cache
3. Main Memory (RAM)
4. Local Storage (SSD/HDD)
5. Remote Storage (Network/Cloud)

**Cache Mechanics:**
- **Cache Hit:** Data in cache (fast)
- **Cache Miss:** Data not in cache, must load from RAM (slow, **stalls CPU**)
- **Cache Lines:** Data loaded in chunks, not single bytes
- **Spatial Locality:** Accessing adjacent data is faster

**Latency Comparison:**
- L1 cache: ~0.5ns
- RAM: ~100ns (200x slower than L1)
- Disk: ~10,000,000ns (100,000x slower than RAM)

**CPU vs GPU:**
- **CPU:** Few powerful cores, serial processing, branching logic
- **GPU:** Thousands of weaker cores, massive parallelism (SIMD), throughput

**Cache Types:**
- Instruction Cache (code)
- Data Cache (variables, game state)

### Potential Exam Questions

- "List the memory hierarchy from fastest to slowest"
- "What is a cache hit vs cache miss?"
- "What are cache lines and why do they matter?"
- "Why is a cache miss expensive?"
- "What is the main difference between CPU and GPU architecture?"
- "What is spatial locality in cache usage?"
- "What are typical performance bottlenecks in games?"

---

## Quick Reference

### Memory Hierarchy Table

| Level | Technology | Speed | Size | Cost |
|-------|-----------|-------|------|------|
| **Registers** | SRAM | Instant | Bytes | Extreme |
| **L1 Cache** | SRAM | 0.5ns | KB | Very High |
| **L2 Cache** | SRAM | 7ns | KB-MB | High |
| **RAM** | DRAM | 100ns | GB | Medium |
| **SSD** | Flash | μs | TB | Low |
| **HDD** | Magnetic | ms | TB | Very Low |

### CPU vs GPU Matrix

| Aspect | CPU | GPU |
|--------|-----|-----|
| **Cores** | Few (4-16) | Thousands |
| **Core Power** | Very strong | Weaker |
| **Parallelism** | Limited | Massive |
| **Best For** | Serial, branching | Parallel, math |
| **Philosophy** | Latency-oriented | Throughput-oriented |

### Cache Performance

**Hit:** Fast, good performance
**Miss:** Slow, **stalls CPU**, hundreds of cycles wasted
**Lines:** Load chunks (64 bytes), exploit spatial locality
