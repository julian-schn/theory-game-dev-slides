# Episode 13: Rendering

## Why Triangles?

Why are triangles the polygon of choice for 3D game rendering?

%

**Four reasons:**

1. **Simplest** type of polygon
2. Always **planar** (4th vertex could break planarity)
3. **Remain triangles** under transformations (affine, perspective)
4. **Hardware optimized** - all commercial graphics hardware designed for triangle rasterization

**Historical:** Decision traces back to first 3D games (Wolfenstein 3D, Doom)

[#rendering](#) [#basic](#)

## Tessellation

What is tessellation in 3D graphics?

%

**Tessellation:** Dividing a surface into a collection of discrete triangles.

**Problem:** Fixed tessellation makes silhouette edges look blocky when close to camera.

**Solution:** Use Level of Detail (LOD) or dynamic tessellation.

[#rendering](#) [#basic](#)

## Level of Detail (LOD)

What is Level of Detail (LOD) and why is it used?

%

**LOD:** Multiple versions of each mesh at different triangle counts.

**Purpose:** Maintain uniform triangle-to-pixel density regardless of camera distance.

**How it works:**
- LOD0: Highest detail (close to camera)
- LOD1, LOD2, ...: Progressively lower detail (farther away)
- Selected automatically based on distance

[#rendering](#) [#optimization](#)

## Z-Buffer / Depth Buffer

What is the z-buffer (depth buffer) and what does it do?

%

**Z-Buffer / Depth Buffer:** Stores **depth information per pixel**.

**Purpose:** Determines **visibility** - what is in front of what.

**Function:**
- Prevents rendering objects behind other objects
- Solves the hidden surface problem
- Essential for proper 3D rendering

[#rendering](#) [#basic](#)

## Local vs Global Illumination

What is the difference between local and global illumination?

%

**Local Illumination:**
- Only **direct lighting**
- Light: Emitted → Bounces **once** → Camera
- **Fast** (real-time friendly)
- Objects don't affect each other's appearance

**Global Illumination:**
- **Indirect lighting** included
- Light bounces **multiple times**
- Accounts for shadows, reflections, interreflection, caustics
- **Slow** but realistic
- Example: Unreal Engine 5's LUMEN

[#rendering](#) [#illumination](#) [#basic](#)

## Phong Model

What is the Phong lighting model and what are its three components?

%

**Phong Model:** Most common **local illumination model** in game engines

**Three Components:**

1. **Ambient:** Overall lighting level of scene (base light)
2. **Diffuse:** Light reflected uniformly in all directions from direct light
3. **Specular:** Bright highlights on glossy surfaces

**Formula:** **I** = Ambient + Diffuse + Specular

[#rendering](#) [#illumination](#) [#basic](#)

## Ambient Diffuse Specular

Describe the three Phong terms: Ambient, Diffuse, and Specular.

%

**Ambient:**
- Overall lighting level
- "Base" illumination everywhere

**Diffuse:**
- Matte reflection
- Uniform in all directions
- Gives object its color

**Specular:**
- Shiny reflection
- Bright highlights
- Depends on viewing angle

[#rendering](#) [#illumination](#) [#advanced](#)

## Textures and Texels

What are texture maps and texels?

%

**Texture Maps:** Bitmapped images applied to surfaces

**Texels:** Texture picture elements (vs screen **pixels**)

**Purpose:** Provide per-pixel surface detail instead of just per-vertex

**Types:**
- Diffuse/Albedo (color)
- Normal maps (bumps)
- Gloss maps (shininess)
- Environment maps (reflections)

[#rendering](#) [#textures](#)

## Mipmapping

What is mipmapping and why is it used?

%

**Mipmapping:** Creating multiple resolution versions of each texture.

**Purpose:**
- Maintain texel density close to 1:1 with pixels
- Prevent **moiré patterns** when texture is far away
- Improve performance and quality

**How it works:**
- Each mip level is 1/2 resolution of predecessor
- GPU selects appropriate level based on distance
- Stored as: 64x64, 32x32, 16x16, 8x8, ...

[#rendering](#) [#textures](#) [#technical](#)

## Texture Filtering

What are the four main texture filtering methods?

%

**From worst to best quality:**

1. **Nearest Neighbor:** Select closest texel (blocky)
2. **Bilinear:** Sample 4 surrounding texels
3. **Trilinear:** Bilinear + sample 2 nearest mip levels
4. **Anisotropic:** Sample trapezoidal region based on view angle (best)

**Trade-off:** Quality vs Performance

[#rendering](#) [#textures](#) [#technical](#)

## Mesh Instancing

What is mesh instancing?

%

**Mesh Instancing:** Same mesh appears multiple times in scene with different transforms.

**Structure:**
- **Shared mesh data** (vertices, triangles)
- **Transformation matrix** per instance (position, rotation, scale)
- Model-to-world matrix converts from local to world coordinates

**Benefit:** Memory efficient - store geometry once, transform many times

[#rendering](#) [#optimization](#)

## Model Space vs World Space

What is the difference between model space and world space?

%

**Model Space (Local Coordinates):**
- Vertex positions relative to object's origin
- Origin at center/feet/convenient location
- Axes aligned with object's natural directions

**World Space (Global Coordinates):**
- Where objects are positioned in the world
- Absolute coordinates

**Transformation:** Model-to-world matrix converts between them

[#rendering](#) [#coordinate-spaces](#)

## Normal Maps

What are normal maps and what do they do?

%

**Normal Maps:** Textures that store **unit normal vectors** at each texel.

**Encoding:** Normal vectors encoded as RGB values

**Purpose:**
- Add surface detail without adding geometry
- Simulate bumps, grooves, scratches
- Cheap visual complexity

**Example:** Make flat surface look bumpy by varying normals

[#rendering](#) [#textures](#) [#advanced](#)

## Dynamic Tessellation

What is dynamic tessellation?

%

**Dynamic Tessellation:** Real-time subdivision of geometry based on camera distance or other factors.

**Use cases:**
- Water surfaces
- Terrain (closer = more detail)
- **Progressive meshes:** Auto-detessellate as object gets farther

**Example:** Unreal Engine 5's Nanite Virtualized Geometry

**Benefit:** Optimal triangle count at all distances

[#rendering](#) [#optimization](#) [#advanced](#)

## Vertex Attributes

What are common vertex attributes in 3D rendering?

%

**Common Vertex Attributes:**

- **Position:** 3D position in mesh
- **Normal:** Surface normal direction
- **Tangent/Bitangent:** For normal mapping
- **Diffuse Color:** RGB color (+ alpha)
- **Specular Color:** Highlight color
- **Texture Coordinates (UV):** Map texture to surface
- **Skinning Weights:** For skeletal animation

These are interpolated across triangle faces for per-pixel rendering.

[#rendering](#) [#technical](#) [#advanced](#)

## Opaque Transparent Translucent

What is the difference between opaque, transparent, and translucent objects?

%

**Opaque:**
- NO light passes through
- Only surface rendering needed
- Most game objects

**Transparent:**
- ALL light passes through without scattering
- Clear image of objects behind
- Example: Glass

**Translucent:**
- SOME light passes through WITH scattering
- Blurry colors hint at objects behind
- Example: Frosted glass, clouds

[#rendering](#) [#advanced](#)

## Winding Order

What is triangle winding order and why does it matter?

%

**Winding Order:** Whether triangle vertices are specified clockwise or counterclockwise.

**Purpose:** Defines **front vs back** face of triangle

**Back Face Culling:**
- GPU ignores back-facing triangles
- Performance optimization (don't render what you can't see)
- Reduces by ~50% triangles rendered for closed meshes

[#rendering](#) [#optimization](#)
