# Episode 8: Virtual Reality

## Motion Sickness Cue Conflict

What is the Cue Conflict Theory of motion sickness in VR?

%

**Cue Conflict Theory:** **Mismatch** between what we expect to see and feel, and what we're actually seeing and feeling.

**In VR Context:**
- Visual system shows movement
- Vestibular system (inner ear) feels stillness
- Brain detects conflict → motion sickness

**Example:** Avatar running in VR while player sits still

[#vr](#) [#motion-sickness](#) [#basic](#)

## VR Latency Requirement

What is the latency requirement for VR and why?

%

**Goal: < 20ms Motion-to-Photon latency**
(Ideally close to 5ms)

**Motion-to-Photon:** Time from physical input to photon on retina

**Why Critical:**
- High latency breaks presence
- Causes motion sickness
- Brain rejects experience as unnatural

[#vr](#) [#latency](#) [#basic](#)

## Motion Sickness Causes

What are the three main causes of motion sickness in VR development?

%

**A: Player sitting still while avatar moving**
- Acceleration, deceleration, rotation
- **Developer has control**

**B: Same static image over multiple frames**
- Head movements have no effect
- **Developer has control**

**C: Correct tracking with too much latency**
- Brain doesn't accept as natural
- **Mostly hardware limitation**

[#vr](#) [#motion-sickness](#) [#advanced](#)

## Inside-Out Tracking

What is inside-out tracking in VR?

%

**Inside-Out:** **Cameras on the headset** track the room

**How it works:**
- Headset determines its own position
- Cameras look outward at environment
- No external sensors needed

**Example:** Meta Quest

[#vr](#) [#tracking](#) [#basic](#)

## Outside-In Tracking

What is outside-in tracking in VR?

%

**Outside-In:** **External sensors/lighthouses** track the headset

**How it works:**
- Fixed base stations placed in room
- Sensors track headset position
- More setup required

**Example:** Valve Index (lighthouse tracking)

[#vr](#) [#tracking](#) [#basic](#)

## Inside-Out vs Outside-In

Compare inside-out and outside-in VR tracking.

%

**Inside-Out:**
- Cameras **on headset**
- Headset tracks room
- Example: Meta Quest
- Easier setup

**Outside-In:**
- **External sensors** track headset
- Base stations in room
- Example: Valve Index
- More accurate (potentially)

[#vr](#) [#tracking](#) [#advanced](#)

## VR Frame Rate

What frame rate requirements does VR have?

%

**VSync required:** Typically **75, 90, or 120 Hz**

**Why:**
- Screen tearing becomes **"world tearing"** in VR
- Must maintain consistent frame rate
- Dropped frames break presence

**Note:** FPS alone isn't enough - latency matters more

[#vr](#) [#performance](#) [#technical](#)
