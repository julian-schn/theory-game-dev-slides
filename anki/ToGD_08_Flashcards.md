# Episode 8: Virtual Reality

## Presence

What is "Presence" in VR?

%

The psychological state of feeling like you are actually in the virtual environment ("being there"), reacting to it as if it were real.

[#vr](#) [#concepts](#)

## Simulation Sickness (Motion Sickness)

What causes Simulation Sickness in VR?

%

A conflict between visual cues (eyes see movement) and vestibular cues (inner ear feels no movement), causing nausea and dizziness. (Cue Conflict Theory).

[#vr](#) [#health](#)

## Motion-to-Photon Latency

What is Motion-to-Photon (M2P) latency and what is the target value for good VR?

%

The time it takes for a physical movement of the user's head to be reflected by an updated image on the display. The target is **< 20 ms**.

[#vr](#) [#performance](#)

## Low Persistence Display

Why is "Low Persistence" important for VR displays?

%

It reduces motion blur and "judder" caused by eye movement during frame display. The pixels are illuminated for only a fraction of the frame time.

[#vr](#) [#hardware](#)

## Screen Door Effect

What is the Screen Door Effect?

%

Visible gaps between pixels in a digital display, appearing like looking through a mesh screen, often noticeable in VR due to magnification.

[#vr](#) [#hardware](#)

## Foveated Rendering

What is Foveated Rendering?

%

A rendering technique that renders the center of the user's gaze (fovea) in high detail and reduces quality/resolution in the peripheral vision to save performance. Requires eye tracking.

[#vr](#) [#rendering](#) [#optimization](#)

## 3DOF vs 6DOF

What is the difference between 3DOF and 6DOF tracking?

%

- **3DOF (Three Degrees of Freedom):** Rotational tracking only (Pitch, Yaw, Roll). You can look around but not move.
- **6DOF (Six Degrees of Freedom):** Rotational + Positional tracking (X, Y, Z translation). You can look around and walk/lean through the virtual space.

[#vr](#) [#tracking](#)

## Timewarp / Asynchronous Timewarp

What is Timewarp in VR?

%

A post-processing technique that shifts the rendered image to match the very latest head rotation data just before displaying it, reducing perceived latency even if the frame rate drops.

[#vr](#) [#rendering](#) [#optimization](#)
