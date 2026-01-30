# Episode 8: Virtual Reality - Study Summary

## Overview

VR creates immersive experiences but requires specific technical considerations to maintain presence and avoid motion sickness.

**Exam Relevance**: Focus on motion sickness (Cue Conflict Theory), latency requirements (< 20ms), and tracking types (inside-out vs outside-in).

---

## Key Concepts

### Motion Sickness (CRITICAL)

#### Cue Conflict Theory
- **Mismatch** between what we expect to see/feel and what we're actually seeing/feeling
- **Example:** Visual motion in VR but body is sitting still
- Brain detects conflict between visual system and vestibular system (inner ear)

#### Development Considerations
**Three main causes:**

**A: Player sitting still while avatar moving**
- Acceleration, deceleration, rotational movements
- **Developer has control**

**B: Same static image over multiple frames**
- Head movements have no effect
- **Developer has control**

**C: Correct tracking with too much latency**
- Brain doesn't accept as natural
- **Mostly hardware limitation**

---

### Latency Requirements (CRITICAL)

**Motion-to-Photon (M2P) Latency:**
- Time from physical input to photon on retina
- **Goal: < 20ms** (ideally close to 5ms)
- Measured in milliseconds, **maximum value** is relevant

**Why Critical:**
- High latency breaks presence
- Causes motion sickness
- Brain rejects experience as unnatural

---

### Tracking Methods

#### Inside-Out Tracking
- **Cameras on headset** track the room
- Headset determines its own position
- **Example:** Meta Quest

#### Outside-In Tracking
- **External sensors/lighthouses** track headset
- Fixed base stations in room
- **Example:** Valve Index (lighthouse tracking)

---

## Exam Focus Points

### Critical Facts to Memorize

**Motion Sickness:**
- **Cue Conflict Theory:** Mismatch between visual and vestibular input
- Caused by: Visual motion while body still, static images, high latency

**Latency:**
- **Motion-to-Photon < 20ms** (goal)
- Ideally close to **5ms**
- High latency → motion sickness

**Tracking:**
- **Inside-Out:** Cameras on headset track room (Quest)
- **Outside-In:** External sensors track headset (Index)

### Potential Exam Questions

- "What is the Cue Conflict Theory of motion sickness?"
- "What is the maximum acceptable latency for VR?"
- "What is the difference between inside-out and outside-in tracking?"
- "What causes motion sickness in VR?"

---

## Quick Reference

| Aspect | Requirement | Why Important |
|--------|-------------|---------------|
| **Latency** | < 20ms (ideally 5ms) | Presence, avoid sickness |
| **Frame Rate** | 75-120 Hz (VSync) | Avoid world tearing |
| **Tracking** | Inside-out or Outside-in | Position/orientation |

| Tracking Type | Sensors | Example |
|---------------|---------|---------|
| **Inside-Out** | On headset | Meta Quest |
| **Outside-In** | External | Valve Index |
