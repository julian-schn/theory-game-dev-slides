# Episode 13: Rendering

## Graphics Pipeline

What are the main stages of the Graphics Pipeline?

%

1. **Application (CPU):** Visibility, Submit geometry.
2. **Geometry Processing (GPU):** Vertex Shader, Clipping, Screen Mapping.
3. **Rasterization (GPU):** Triangle Setup, Traversal, Pixel Shader, Merging.

[#rendering](#) [#pipeline](#)

## Z-Buffering (Depth Buffering)

What is Z-Buffering?

%

A technique to resolve visibility. A buffer stores the depth (Z-value) of the closest pixel rendered so far. New pixels are only drawn if their depth is closer than the stored value.

[#rendering](#) [#techniques](#)

## Vertex Shader vs. Pixel Shader

What is the difference between a Vertex Shader and a Pixel Shader?

%

- **Vertex Shader:** Processes individual vertices (transforming positions, e.g., Model to Clip Space).
- **Pixel Shader (Fragment Shader):** Processes individual fragments (pixels) to determine their final color (lighting, texture lookup).

[#rendering](#) [#shaders](#)

## Mipmapping

What is Mipmapping?

%

A sequence of pre-calculated, lower-resolution versions of a texture. The GPU selects the appropriate level based on distance to reduce aliasing (shimmering) and unintended patterns (Moiré) and improve cache coherence.

[#rendering](#) [#textures](#)

## Local vs. Global Illumination

What is the difference between Local and Global Illumination?

%

- **Local:** Only considers light coming directly from a source to the surface (e.g., Phong shading).
- **Global:** Considers indirect light that bounces off other surfaces (e.g., reflection, refraction, shadows, radiosity).

[#rendering](#) [#lighting](#)

## Forward vs. Deferred Rendering

What is Deferred Rendering?

%

A technique where geometry logic is separated from lighting logic.
1. Render geometry properties (Depth, Normal, Color) into geometric buffers (**G-Buffer**).
2. Apply lighting in a second pass using the G-Buffer data.
*Allows for many more dynamic lights compared to Forward Rendering.*

[#rendering](#) [#techniques](#)

## Aliasing / Anti-Aliasing (AA)

What is Aliasing in graphics and how does AA fix it?

%

Aliasing is the "jagged" stair-step effect on diagonal edges due to square pixels. Anti-Aliasing (MSAA, FXAA, etc.) smooths these edges by blending colors at the boundaries.

[#rendering](#) [#quality](#)
