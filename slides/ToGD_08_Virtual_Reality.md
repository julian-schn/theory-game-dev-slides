# Episode 8: Virtual Reality

> **Course:** Theory of Game Development
> **Source:** ToGD_08_Virtual_Reality.pdf

---

*[Images showing various VR headsets: Meta Quest 2, Valve Index, PlayStation VR2, Samsung Gear VR, Xiaomi Mi VR, Google Daydream, Google Cardboard]*

---

## The concept of presence

The feeling you are actually some place else

- Reaching out for a virtual object
- Dodging virtual obstacles
- Disoriented when returning to the real world

For many people, presence is simply magic!

*[Image: AMD LiquidVR "In pursuit of Presence" graph showing progression from Basic 2D Rendering to Full Presence]*

*[Images showing person in VR experiencing presence in virtual environments]*

---

## Simulation Sickness

Also known as **motion sickness**

Disagreement exists between visually perceived movement and the vestibular system's sense of movement.

*[Comic strip showing Bethesda VR announcement and player getting sick]*

*[Image: Child experiencing car sickness]*

---

## Simulation Sickness Theories

### Cue Conflict Theory

Mismatch between what we expect to see and feel and what we are actually seeing and feeling.

### Postural Instability Theory

Our body is constantly making small adjustments to not fall over and relies on accurate sensory input to do so.

### Poison Theory

Evolutionary: One of the only times you will experience sensory input that is different than what you expect, or when you get all dizzy and have problems standing up, is when you have been poisoned.

---

## Simulation Sickness - Development Considerations

Potential causes of simulation sickness in VR

### A: Player is sitting still, while the avatar is moving
- Acceleration, deceleration, rotational movements, etc.

### B: Showing the same static image over multiple frames
- Head movements have no effect

### C: Correct tracking with too much latency
- Brain does not accept this as natural

Developers have (limited) control over **A** and **B**, while **C** is mostly caused by hardware limitations!

*[Image showing VR scene with floating sheep and distortion]*

---

## Frame Rate and Latency (1/2)

### Frame Rate
Describes the number of frames rendered (per second)

- VSync is required in VR (typically 75, 90, 120 Hz)
  - Screen tearing becomes "world tearing" in VR!
- FPS alone is not enough information to determine VR latency
  - Command buffering, double/triple buffering, post image processing, etc.

### Latency (overall latency)

- Time from physical input to photon on retina → Motion-to-Photon (M2P)
- Measured in milliseconds, maximal value is relevant
- Displays "scan" the front buffer line-wise
  - app-to-photon-start versus app-to-photon-end → app-to-mid can be used
- VR headsets typically have a photodiode to measure latency

**=> Goal [for latency] is < 20 ms, and hopefully close to 5 ms**

---

## Frame Rate and Latency (2/2)

### Causes of latency

- Input sensor processing
- Simulation of the game loop
- Frame-queueing (command buffer on GPU)
- Rendering (processing of draw calls)
- VSync (waiting for next frame)
- Image transmission (ports have limited bandwidth)
- Display electronics (post-processing and scanning)
- Pixel-switching
  - TFT is much slower than OLED

*[Diagram showing latency breakdown: Mouse Lag: 8ms, GPU Time: 30ms/33FPS, CPU Time: 20ms, Frame Transmission: 16.67ms, Double Buffer vsync: 16.67ms, LCD Response Time: 12ms, Total: 103.3ms]*

---

## Hardware Setup (1/4)

### Displays and resolution

- OLED (in contrast to TFT) has higher contrast (black) and is faster
- Human eye has a angular resolution of 0.07°
  - Theoretically, 576 Mega pixel @ FOV 120° FOV are required
  - Ironically, low resolution has little impact on the experienced presence
- The pixel density of the display needs to be high (pixel screendoor)

*[Diagrams showing:]*
- **LOW PIXEL FILL FACTOR**: Visible gaps between pixels
- **HIGH PIXEL FILL FACTOR**: Minimal gaps between pixels

---

## Hardware Setup (2/4)

### Typical setup of HMDs

*[Diagram showing HMD optical setup with lenses and display creating geometric distortion]*

### Problems

- Geometric distortion
- Chromatic aberration
- Focus point is only in the middle

*[Diagrams showing:]*
- Axial chromatic aberration (blue and red light separation)
- Lateral chromatic aberration
- Rectilinear vs geometric distortion in HMD view

---

## Hardware Setup (3/4)

### Barrel Distortion

*[Diagram showing:]*
- **Barrel Distortion (In-Engine)**: Grid with outward bulge
- **Pin-cushion Distortion (From Rift Lenses)**: Grid with inward pinch
- **No Distortion (Final Observed Image)**: Straight grid

**=> Higher rendering resolution is required! (~1.5-2.0 times)**

### Image calibration (to correct chromatic aberration)

*[Diagram showing:]*
- **Renderbuffer (intern)**: Simple stick figure scene
- **Bildaufbereitung (Frontbuffer)**: Distorted dual-eye view with color separation correction

---

## Hardware Setup (4/4)

### Head tracking

Limited by latency, noise, and drift

**Rotational tracking** (3 degrees of freedom)
- Accelerometer, gyroscope, magnetometer

**Positional tracking** (3 degrees of freedom)
- Inside-out: HMD tracks environment
- Outside-in: External sensor tracks HMD

*[Diagrams showing:]*
- Pitch, yaw, and roll axes on head model
- Recommended HMD positioning (130 cm horizontal, 50 cm vertical)
- IR tracking markers on HMD
- Point cloud tracking visualization
- 3D wireframe head tracking

---

## Head Tracking (1/3)

### Positional tracking using external sensors or trackers

*[Images showing:]*
- HTC Vive room-scale tracking setup diagram
- HTC Vive Lighthouse base station
- Oculus Rift sensor setup with 4 cameras
- VR headset and controllers with tracking LEDs

---

## Head Tracking (2/3)

### Positional tracking: HTC Vive Pro / Valve Index

- Backwards compatible with HTC Vive trackers and controllers
- Full support for second-generation Lighthouse 2.0 trackers
  - Up to four base stations for more accurate tracking
  - Tracking area up to 100 meters squared (33 x 33 feet)
- (also wireless, based on Intel's low-latency WiGig technology)

*[Image: HTC Vive Pro headset with controllers and base stations]*

---

## Head Tracking (3/3)

### Positional tracking: (old) Oculus Rift / PlayStation VR

*[Images showing:]*
- Oculus Rift CV1 with Touch controllers and 4 sensors
- Oculus Rift controllers with tracking LEDs
- PlayStation VR headset and Move controllers
- PlayStation VR in use with camera tracking

---

## Positional tracking using internal cameras

### Oculus/Meta Rift/Quest, Windows Mixed Reality, HoloLens, Playstation VR 2, (Apple Vision Pro), ...

**"True" inside-out tracking with no base stations**

- Multiple (visible-light, low-resolution, black and white) cameras to observe features in the environment
- Fused with Inertial Measurement Unit (IMU) data to determine a precise position of the device in the environment

### Downsides

- Sufficient environmental features are required
  - Also, the environment might change unexpectedly...
- Enough light is needed (may not work in the dark)
- Controllers need to be in the cameras' field of view

*[Images showing:]*
- PlayStation VR2 with controllers
- Windows Mixed Reality headsets (Acer, HP, Lenovo, Dell, ASUS)
- Oculus Rift S controllers
- Windows MR environment setup

---

## Eye Tracking in VR

### How does it work?

- Measuring the distance between the pupil center and the reflection of the cornea
- Infrared light, invisible to the human eye, creates this reflection while cameras record and track the movements
- Special challenge in VR: Vergence distance != focal distance

### What are the benefits?

- Foveated rendering: Reducing the image quality in the peripheral vision
- Enhanced visual realism
- Better depth perception
- Gaze-based interactions

*[Images and diagrams showing:]*
- Eye tracking visualization with pupil detection
- PlayStation VR2 eye tracking calibration
- Vergence distance vs focal distance diagrams
- Eye convergence on objects at different depths

---

## Optimization Techniques (1/7)

### Low Persistence

- Eyes automatically correct the head movement (vestibulo-ocular reflex)
  => With an HMD, the image "smears" over the retina (strobing)
- A low persistence display flashes quickly, then shows a black image

*[Diagram showing eye and virtual monitor with vestibulo-ocular reflex]*

*[Comparison images showing:]*
- **LOW PERSISTENCE**: Sharp, clear image with reduced motion blur
- **FULL PERSISTENCE**: Blurred, smeared image with motion blur

---

## Optimization Techniques (2/7)

### Low persistence displays

*[Diagrams showing three scenarios:]*

1. **Real movement**: Smooth diagonal line path of real object in scene
2. **Full persistence**: Stepped/stair-step pattern where object is held in position, showing one frame
3. **Low persistence**: Point samples along the path, showing discrete positions per frame

*[Bottom diagrams showing temporal representation:]*
- **Real movement**: Continuous diagonal line over time (infinite fps)
- **Full persistence**: Single vertical bar per frame
- **Low persistence**: Discrete dots per frame

---

## Optimization Techniques (3/7)

### Dynamic Motion Prediction (DMP)

- Current image is created based on "old" data
  - Mostly importantly the camera matrices
- Idea: Use the natural inertia of the human head to form predictions
  - The head will not instantly invert its motion

**Accuracy of DMP depends on...**
- Quality and noise of the sensor data
- Prediction strategy (angular acceleration versus angular velocity)
- Underlying filtering model (e.g. Bayes, Kalman)
- Number and frequency of measurements
- Length of the prediction interval

**Inertial Measurement Unit (IMU) operates with ~1kHz**
- A large number of measurements is available
- Prediction intervals can be reasonably short

---

## Optimization Techniques (4/7)

### Stencil Rejection / Hidden Area Mesh

- Stencil out pixels which cannot be seen anyway
- Roughly 17% fill rate can be saved

*[Comparison images showing:]*
- **Wasted pixels**: VR dual-eye view with red circles highlighting unused corner areas
- **Hidden area mesh**: Same view with mesh overlay blocking out unused areas with red X patterns

---

## Optimization Techniques (5/7)

### Multi-Resolution Shading / Multi-Projection

*[Diagrams showing three approaches:]*

**Constant pixel density**: Flat resolution across distance from center
**Ideal pixel density**: Curved/circular distribution matching eye perception
**Multi-Resolution Shading**: Stepped approximation of ideal

**A: Render multiple viewports**
*[Image showing central high-res viewport]*

**B: Scale & blend together**
*[Image showing 9-panel grid blend]*

**C: Lens predistortion**
*[Image showing barrel-distorted final output]*

---

## Optimization Techniques (6/7)

*[Valve logo]*

### Adaptive Quality

| Quality Level | MSAA | Resolution Scale | Render Resolution |
|--------------|------|------------------|-------------------|
| +6 | 8x | 1.4 | 2116x2352 |
| +5 | 8x | 1.3 | 1965x2184 |
| +4 | 8x | 1.2 | 1814x2016 |
| +3 | 8x | 1.1 | 1663x1848 |
| +2 | 8x | 1.0 | 1512x1680 |
| +1 | 4x | 1.1 | 1663x1848 |
| **0** | **4x** | **1.0** | **1512x1680** |
| -1 | 4x | 0.9 | 1360x1512 |
| -2 | 4x | 0.81 | 1224x1360 |
| -3 | 4x | 0.73 | 1102x1224 |
| -4 | 4x | 0.65 | 992x1102 |

### Fixed Foveated Rendering
*[Images showing green circles in center with high detail, black circles in periphery]*

### Radial Density Masking
*[Images showing checkerboard pattern density variation with zoom detail]*

---

## Optimization Techniques (7/7)

### Queue-Ahead / Running Start

- To guarantee low latency, CPU and GPU must be synchronized
- Problem: Issuing draw calls takes time and wastes resources

*[Timeline diagrams showing:]*

**Top diagram**: GPU Bubble! - wasted time between render thread submitting work and GPU processing, VSync intervals 50-51

**Bottom diagram**: Optimized with 2ms running start - reduced GPU bubble, better utilization, frames 50-51 and 110-112

---

## Advanced Optimization Techniques (1/3)

### Late-Latching

The camera view matrix is not calculated when sending the commands to the GPU, but when the first command is processed.

- The headset constantly updates the matrix based on the newest sensor data and the GPU can read the data directly from the RAM.
- Similar principle is used for a hardware mouse cursor.

*[Timeline diagram showing:]*
- **Tracking**: Frequent sampling (yellow bars)
- **Simulation**: Frame N and N+1
- **Rendering**: Frame N-1 and N (with green arrow showing late-latching)

**Caveats and limitations:**
- Commands are still buffered, only the view matrix is "up-to-date"
- The CPU simulation cannot assume a particular view matrix
- Shader code must be rewritten to use the proper view matrix
- Culling mechanisms must be more "tolerant"

---

## Advanced Optimization Techniques (2/3)

### Timewarp

Correct head rotation is crucial and late-latching alone is not enough to satisfy the latency requirement of < 20 ms

**Idea: Modify the scene after rendering**
- Pixels are shifted in a post processing step

**Problems:**
- Occlusion information is not available
- (Thus) only applicable to rotation
- Black borders in the peripheral vision
  => The frame rate must be high enough!
- Early and late display pixels have different latencies

*[Diagrams showing:]*
- Pixel repositioning for head rotation (x1, x2, x3 positions)
- Timeline: Read Sensors → (simulation + rendering) → Read Sensors, TimeWarp + Lens-Distortion
- Frametime vs Masked latency illustration

---

## Advanced Optimization Techniques (3/3)

### Asynchronous Timewarp

- Like Timewarp, but on another thread in parallel (i.e. asynchronously) with rendering.
- Framerate and display frequency can be decoupled!
- Thus render times are more flexible and the hardware is utilized better.

*[Timeline diagram showing:]*
- **CPU Eye Render Thread**: Left | Right | Left | Right alternating
- **CPU Time warp Thread**: TW inserted between render frames
- **GPU Command Processor**: Left | R-1 | TW | R-2 | Left | TW | Right | L-1 | TW | L-2 | Right | TW

**GPU Priorities / Preemption:**
- Application must be able to pause the rendering, to update a new frame at any time.
- May not be available on every platform and for every graphics driver.

---

## Finally! VR Works!

We have come a long way...

*[Images showing:]*
- Historical stereoscope viewer from 1800s (wooden device)
- Modern Oculus Rift user experiencing VR

---

## Valve: Advanced VR Rendering Performance

### But wait… a video from 2016!?

- All of this information is still relevant and up-to-date
- The only real advancement worth adding is Foveated Rendering (FR)
  - FR combines eye tracking with multi resolution shading
  - However, hardware availability and added latency are persistent issues

*[YouTube video thumbnail: "GDC 2016: Advanced VR Rendering Performance by Alex Vlachos" - 5.1K views • 6 years ago - TheVeikk0]*

https://www.youtube.com/watch?v=DdL3WC_oBO4

---

## References

- http://www.popularmechanics.com/technology/digital/gaming/eyeballs-on-with-the-oculus-rift-14977992
- http://www.gamasutra.com/blogs/BenLewisEvans/20140404/214732/Simulation_Sickness_and_VR__What_is_it_and_what_can_developers_and_players_do_to_reduce_it.php
- Untersuchung aktueller Virtual Reality Technologien am Beispiel einer Applikation zur Visualisierung und Konfiguration eines Fahrzeugs (Bachelor Thesis), Rupert Jung, Hochschule der Medien, 2015.
- https://en.wikipedia.org/wiki/HTC_Vive
- https://www.kavlos.com/ready-experience-virtual-reality-htc-vive-ready-outstanding-features/
- http://gizmodo.com/this-is-how-valve-s-amazing-lighthouse-tracking-technol-1705356768
- https://en.wikipedia.org/wiki/Oculus_Rift
- http://www.gizmag.com/oculus-rift-vs-htc-vive/41361/
- http://www.roadtovr.com/oculus-rift-really-get-money/
- http://arstechnica.com/gaming/2016/03/how-valve-got-passable-vr-running-on-a-four-year-old-graphics-card/
- https://docs.microsoft.com/en-us/windows/mixed-reality/enthusiast-guide/tracking-system
- https://www.digitaltrends.com/computing/htc-vive-pro-vive-focus/
- https://www.digitaltrends.com/virtual-reality/htc-vive-vs-htc-vive-pro/
- https://mavricresearch.com/2021/07/27/how-one-rendering-technique-is-improving-vr-performance/
- https://imotions.com/blog/learning/best-practice/vr-eye-tracking/

---

*Transcribed from Theory of Game Development lecture slides*
