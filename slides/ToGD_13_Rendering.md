# Episode 13: Rendering

> **Course:** Theory of Game Development
> **Source:** ToGD_13_Rendering.pdf

---

*[Image: Cornell box rendering showing colored walls (red, green, blue) with spheres and boxes demonstrating light simulation]*

*[Diagram: Graphics pipeline flowchart showing: Primitive Assembly → Vertex Shader → Geometry Shader → Clipping → Screen Mapping → Triangle Setup → Triangle Traversal → Early Z Test → Pixel Shader → Merge/ROP → Frame Buffer, with Stream Output branch and Programmable/Configurable/Fixed-Function stages indicated]*

---

## Introduction

- 3D graphics is one of the first things that comes to mind when thinking of video games!
- 3D rendering is an exceptionally broad and profound topic…
  - … there's simply no way to cover all of the details in a single lecture!
- The lecture is just a starting point
  - Largely based on the book "Game Engine Architecture"
  - There are many excellent books, articles, video, etc.
- Goal of the lecture
  - Make you more familiar with the subject in general
  - Give you a basic idea of the complexity of it all
  - Cover the foundations of math, as well as software- and hardware-pipelines
  - Hint at some advanced topics and optimization techniques
  - Provide a starting point for further research

*[Images: Game Engine Architecture book cover (3rd Edition) and Real-Time Rendering book cover (4th Edition)]*

---

## A quick overview before we begin

*[YouTube video thumbnails for two educational graphics pipeline videos - 10:51 duration]*

https://www.youtube.com/watch?v=brDJVEPOeY8

https://www.youtube.com/watch?v=bGe-d09Nc_M

---

## Foundations of Depth-Buffered Triangle Rasterization

- Rendering a three-dimensional scene involves the following basic steps:
  - A virtual scene is described (in terms of 3D surfaces) in some mathematical form
  - A virtual camera is positioned and oriented to produce the desired view of the scene
    - modeled as an idealized focal point, with an imaging surface (aka near plane)
  - Various light sources are defined
  - The visual properties of the surfaces in the scene are described
    - Define how light should interact with each surface
  - The *rendering equation* (also called the shading equation) is solved for every pixel
- All of this must happen at least 30 times per second to achieve "real-time"
  - In contrast: Rendering a single frame for a CG movie might take multiple hours...
  - Thus, it is truly amazing, what real time graphics can achieve nowadays!

*[Diagram: 3D scene with camera, view frustum, near plane, and rendered image showing geometric primitives (cube, pyramid, sphere) being projected onto the imaging surface]*

---

## Describing a Scene

- An object might be…
  - *opaque* (in which case light cannot pass through its volume)
    => can be rendered considering only the object's surface
  - *transparent* (in which case light passes through it without being scattered, so that we can see a reasonably clear image of whatever is behind the object)
  - *translucent* (meaning that light can pass through the object but is scattered in all directions in the process, yielding only a blur of colors that hint at the objects behind it)
    => both require us to model how light is *reflected*, *refracted*, *scattered* and *absorbed*
- Most game engines approximate this as simply *alpha* (*transparency*)
  - Can lead to visual anomalies (e.g. wrong rendering of far sides)
  - Even amorphous objects like clouds of smoke are often represented using particle effects, which are typically composed of large numbers of semitransparent rectangular cards
  - It's safe to say that most game rendering engines are primarily concerned with rendering *surfaces*

*[Diagram: Three illustrations showing transparent (ALL light passes through), translucent (SOME light passes through), and opaque (NO light passes through) objects with flashlight beams]*

---

## Triangle Meshes (1/3)

- Surfaces can be described in many ways
  - Parametric surface equation, normal patches, subdivision surfaces, etc.
  - Games usually use *triangle meshes* to model surfaces
- *Triangles* are the polygon of choice because…
  - It is the *simplest* type of polygon
  - It is always *planar* (a fourth vertex could break that)
  - Triangles *remain triangles* under most kinds of transformations, including affine transforms and perspective projections (worst case: it becomes a line segment)
  - Virtually all commercial graphics-acceleration hardware is designed around *triangle rasterization*
    - This decision can be traced all the way back to the first software rasterizers used in the earliest 3D games like Castle Wolfenstein 3D and Doom

*[Images: Triangle mesh wireframe of dolphin model, planar graph diagrams showing planar vs non-planar examples (including K₄ butterfly graph and K₅, K₃,₃ non-planar graphs), and Wolfenstein 3D gameplay screenshot]*

---

## Triangle Meshes (2/3)

- *Tessellation*: Dividing a surface up into a collection of discrete polygons / triangles
  - Problem: *Fixed tesselation* can make silhouette edges to look blocky (objects are usually modeled with *fixed tesselation*)
- Ideally, we'd like to have a *uniform triangle-to-pixel density*, no matter how close or far away the object is
  - Alternate versions of each mesh, each known as a *level of detail (LOD)* are created
    - LOD level is selected based on camera distance (LOD0, LOD1, ...)
  - Some game engines apply *dynamic tessellation* techniques
    - Water, terrains, etc.
  - *Progressive meshes* are a technique for dynamic tessellation
    - Mesh is automatically detessellated as the object gets farther away
    - E.g. Unreal Engine 5's *Nanite Virtualized Geometry* system

*[Images: Low-poly torus showing blocky edges, and multiple LOD versions of a torus showing progressive detail reduction from high-poly wireframe to low-poly]*

---

## Triangle Meshes (3/3)

### Constructing a *triangle mesh*

- *Winding order*: Clockwise or counterclockwise defined front or back of the triangle
  - *Back face culling* ignores back facing triangles while rendering
- **Triangle lists (1)** define a mesh by vertices in groups of three
- **Indexed triangle lists (2)** define vertices once with no duplication and use lightweight indices to define the triples of vertices that constitute triangles
- **Triangle strips and triangle fans (3)** predefine the order in which vertices must appear and how they are combined to form triangles
- While rendering, previous vertices are *cached* by the GPU
  - Thus, the order in which they appear matters greatly!

*[Diagrams showing: (1) Triangle list with separate vertices for each triangle, (2) Indexed triangle list with shared vertex array and index array, (3) Triangle strips and fans with sequential vertex interpretation. Also includes triangle winding order diagram showing vertices P₁, P₂, P₃ and edges e₁₂, e₂₃, e₃₁ with normal vector N]*

---

## Model Space, World Space, and Mesh Instancing

- Position vectors of a triangle mesh's vertices are usually specified relative to a convenient local coordinate system called *model space*
  - Origin may be at the center of mass, between the feet, or at some other convenient place
  - The axis are arbitrary, but they typically align with the natural "front," "left," "right" and "up" directions on the model
- A *mesh instance* might appear several times in a scene
  - Contains a reference to its *shared mesh data* and a *transformation matrix* that converts the mesh's vertices from model space to world space (aka *model-to-world matrix*)

**M**ₘ→w = [(RS)ₘ→w  0]
         [  tₘ     1]

3x3 *RS* rotates and scales

*tₘ* is the translation (or position)

*[Images: Aircraft model showing local coordinate axes (U, L, F vectors), and isometric cube arrangement showing mesh instancing with purple and black cubes]*

---

## Describing the Visual Properties of a Surface (1/5)

- To properly render and light a surface, we need a description of its *visual properties*
  - Geometric information (vertex and normal), diffuse color, shininess/reflectivity, roughness or texture, degree of opacity or transparency, index of refraction and other optical properties, animation over time, and potentially more.

  => *Light-object interaction* is the key to rendering photorealistic images!

### *Light-object interactions*

- Light behavior is governed in part by the *medium* through which it is traveling and in part by the shape and properties of the *interfaces* between different types of media (solid, water, glass, …)
  - It can be *absorbed*
  - It can be *reflected*
    - Reflections can be *diffuse*, *specular*, or *anisotropic* (angle dependent)
    - We can see the color of objects because some light is absorbed and some is reflected
  - It can be *transmitted* through an object, usually being refracted (bent) in the process
    - Can additionally be *scattered*, partially *absorbed*, and *refracted*
  - It can be *diffracted* when passing through very narrow openings

=> Only the first three are considered in real time rendering

*[Image: Fantasy game scene showing character on horseback in water with mountains in background, demonstrating various light interactions]*

---

## Describing the Visual Properties of a Surface (2/5)

### *Vertex attributes*

- *Position vector*: The 3D position of the vertex in the mesh
- *Vertex normal*: This vector defines the unit surface normal at the position of a vertex
- *Vertex tangent* and *bitangent*: Perpendicular to one another and to the vertex normal
- *Diffuse color* of the surface expressed in the RGB color space (usually with alpha)
- *Specular color* describes the color of the specular highlight
- *Texture coordinates* allow texture to be "shrink wrapped" onto the surface of a mesh (*texture mapping*)
- *Skinning weights*: In skeletal animation, the vertices of a mesh are attached to individual joints in an articulated skeleton

### *Attribute interpolation*

- When rendering a triangle, we need to know the values of the attributes on a *per-pixel* basis, not a per-vertex basis
- Thus, the attributes are *linearly interpolated* along triangle edges (*Gouraud shading*)

*[Images: Skeletal animation wireframe showing bone structure with character models in Counter-Strike, gradient triangle showing color interpolation, wireframe and smooth-shaded sphere comparison]*

---

## Describing the Visual Properties of a Surface (3/5)

### *Vertex normals and smoothing*

- To determine how a ray of light will reflect from a point on a surface, most lighting models make use of a vector that is normal to the surface at the point of the light ray's impact
- Therefore, the directions of a mesh's vertex normals can have a significant impact on the final appearance of a mesh

### *Textures*

- Surface properties on a per vertex basis can be too coarse-grained
- To overcome the limitations of per-vertex surface attributes, rendering engineers use bitmapped images known as *texture maps*
- A texture often contains color information and is usually projected onto the triangles of a mesh
- But a texture can contain other kinds of visual surface properties
- The individual picture elements of a texture are called *texels* to differentiate them from the pixels on the screen

*[Images: Cube with flat shading vs smooth shading showing normal vector differences, and two spheres demonstrating smooth shading quality differences]*

---

## Describing the Visual Properties of a Surface (4/5)

### Types of textures (common examples)

- *Diffuse map*, or *albedo map*: describes the diffuse surface color
- *Normal maps*: Store unit normal vectors at each texel, encoded as RGB values
- *Gloss maps*: Encode how shiny a surface should be at each texel
- *Environment maps*: Contain a picture of the environment for rendering reflections

- To map a triangle onto a 2D texture, we simply specify a pair of *texture coordinates* *(ui, vi)* at each vertex *i*.
  - Four *texture addressing modes* are available:

*[Images: AWP sniper rifle model with wireframe and texture atlas showing UV mapping (including diffuse texture and normal map overlays), rally car wireframe with multiple texture maps applied (including British flag livery), Counter-Strike in-game screenshots showing textured weapons, and texture addressing mode diagrams showing Wrap vs Clamp patterns (F letter tiling), and Mirror vs Border behaviors]*

---

## Describing the Visual Properties of a Surface (5/5)

### *Texel density* and *mipmapping*

- *Texel density* changes as a texture-mapped object moves relative to the camera (it is often not 1:1)
- Can lead to overly large texels or to a *moiré banding pattern*
- To maintain a density that is close to 1 we use a technique called *mipmapping*
  - For each texture, we create a sequence of lower-resolution bitmaps, each of which is one-half the resolution of its predecessor
  - The graphics hardware selects the appropriate mip level based on a triangle's distance away from the camera

### *Texture filtering*: The GPU usually has to sample more than one texel and blend the resulting colors to get to the final color

- *Nearest neighbor*: Select the texel closest to the pixel center
- *Bilinear*: Four surrounding texels are sampled
- *Trilinear*: Additionally samples the two nearest mip levels
- *Anisotropic*: Samples texels within a trapezoidal region corresponding to the view angle

- *Materials* are a combination of *textures* plus *shader programs*

*[Images: Moiré pattern visualization, mipmap chain showing F character at 64x64, 32x32, 16x16, 8x8 resolutions, texture filtering comparison showing nearest vs bilinear vs trilinear on grid patterns, and Counter-Strike settings menu showing texture filtering options including anisotropic 4X with explanatory tooltip]*

---

## Local and Global Illumination Models (1/3)

- *Lighting* is at the heart of all CG rendering
  - Without it, scene look flat and artificial
  - The term *shading* is often used as a loose generalization of lighting plus other visual effects

### *Local and global illumination models*

- *Local illumination* models only account for direct lighting in which light is emitted, bounces off a single object in the scene, and then proceeds directly to the virtual camera
  - Objects do not affect one another's appearance
- *Global illumination* models take indirect lighting into account, where light bounces multiple times off many surfaces before reaching the virtual camera
  - Either *one specific phenomenon* (shadows, reflections, interreflection, caustics, etc.),
  - or a holistic to account of a *wide range of optical phenomena* (ray tracing, radiosity, etc.)
    - Unreal Engine 5's LUMEN is a modern example of GI

*[Images: Comparison of scene without global illumination (flat lighting) vs with global illumination (realistic light bounces and shadows)]*

---

## Local and Global Illumination Models (2/3)

### The *Phong* model is most common local lighting model used by game engines

- The *ambient* term models the overall lighting level of the scene
- The *diffuse* term accounts for light that is reflected uniformly in all directions from each direct light source
- The *specular* term models the bright highlights we sometimes see when viewing a glossy surface

*[Images: Visual breakdown showing Ambient + Diffuse + Specular = Phong Reflection, demonstrating how the three components combine]*

- The intensity *I* of light reflected from a point can be expressed with the following vector equation:

**I** = (**k**ₐ ⊗ **A**) + ∑ᵢ [**k**ᴅ(**N** · **L**ᵢ) + **k**ₛ(**R**ᵢ · **V**)ᵅ] ⊗ **C**ᵢ

- Essentially, the viewing vector **V**, reflected lighting vector **R**, the ambient light intensity **A**, the surface normal **N**, the surface properties *k*ₐ,ᴅ,ₛ, and the light sources color **C** and direction **L** are all taken into account to calculate the output for each color channel R, G, and B

=> for an exact explanation, please refer to the book Game Engine Architecture

---

## Local and Global Illumination Models (3/3)

### Modeling *light sources*: We approximate real-world lights using simplified models

- *Static lighting*: Precalculate Phong lighting on a per-pixel basis and store the results in a kind of texture map known as a *light map*
- *Ambient light*: One of the Phong terms, a simple color value
- *Directional light*: A light source that is effectively an infinite distance away
- *Point lights*: Radiates uniformly in all directions, usually has falloff
- *Spot light*: Like a point light but with a restricted to a cone-shaped region
- *Area light*: Various "tricks" are used for simulation (e.g. bluring shadows)
- *Emissive objects*: Modeled using an emissive texture map (always full intensity)

- Often, a combination of light effects is used:
  - E.g. a flash light might be built out of an emissive texture, a colocated spot light, a yellow translucent mesh, some camera-facing transparent cards, and a projected texture

*[Images: Game scenes showing flashlight effects in dark environments with volumetric lighting and projected textures]*

---

## The Virtual Camera (1/3)

- We treat the camera as an ideal focal point with a rectangular virtual sensing surface called the *imaging rectangle* floating some small distance in front of it
  - The focal point of the virtual camera is the origin of a 3D coordinate system known as *view space* or *camera space* (specified by a *view-to-world* matrix)
  - When rendering a triangle mesh, its vertices are transformed first from *model space* to *world space*, and then from *world space* to *view space*.
    - We thus need the *world-to-view matrix*, which is the *inverse of the view-to-world matrix*

### *Projections*: Special kinds of transforms to render a 3D scene onto a 2D image plane

- *Perspective projection* is the most common projection in computer graphics, because it mimics the kinds of images produced by a typical camera
- *Orthographic projection* is primarily for rendering plan views for editing purposes, and for overlaying 2D graphics onto the screen for heads-up displays and the like

*[Diagrams: View frustum showing perspective projection (with near plane, far plane, and camera frustum) transforming to normalized cube, and orthographic projection doing the same with parallel lines instead of converging perspective]*

---

## The Virtual Camera (2/3)

- Both perspective and orthographic projections transform points in view space into a coordinate space called *homogeneous clip space*
  - A rectangular prism extending from −1 to +1 along the three axis
  - Independent from the used *projection*, the *screen resolution*, and the *aspect ratio*
- *Screen space* is a two-dimensional coordinate system whose axes are measured in terms of screen pixels
  - We can render triangles expressed in homogeneous clip space by simply drawing their *(x, y)* coordinates and ignoring *z*
  - *Screen mapping*: Scale and shift the clip-space coordinates so that they lie in screen space rather than within the normalized unit square
  - The final rendered image is stored in a bitmapped color buffer known as the *frame buffer*
    - *Double buffering*: While one is being scanned by the display hardware, the other one can be updated by the rendering engine
    - *Triple buffering*: The rendering engine can start work on the next frame, even while the previous frame is still being scanned by the display hardware (higher FPS, but also more lag)

*[Diagrams: Homogeneous clip space cube showing coordinate system with near plane and labeled vertices, and screen space mapping showing transformation to 16:9 aspect ratio pixel coordinates]*

---

## The Virtual Camera (3/3)

### *Rasterization*: Fill in the pixels a triangle overlaps

- The triangle's surface is broken into pieces called *fragments*
  - Each fragment must pass a number of tests and hence may be discarded

### To implement triangle occlusion properly, rendering engines use a technique known as *depth buffering* or *z-buffering*

- Every fragment has a z-coordinate that measures its depth "into" the screen
- When a fragment's color is written into the frame buffer, its depth is stored into the corresponding pixel of the *depth buffer*
- When another fragment (from another triangle) is drawn into the same pixel, the engine compares the new fragment's depth to the depth already present in the depth buffer any draws if it is closer to the camera or else discards it
- *Z-Fighting* occurs, if multiple fragments "fight" over the same depth value
  - Most of the depth buffer's precision is concentrated near the camera
  - (*W-Buffering* can mitigate this problem by using view-space z-coordinates
    - More expensive, because we cannot linearly interpolate depths directly)

*[Diagrams: Rasterization showing triangle being broken into fragments and pixels, depth buffer visualization showing first/second triangle depth comparison with question marks, and depth precision graphs showing ρₙₑ = 1/ρₚₛ distribution]*

---

## The Rendering Pipeline (1/7)

- A *pipeline* is an ordered chain of computational stages, each with a specific purpose, operating on a stream of input data items and producing a stream of output data
  - The most important attributes of every pipeline are its *throughput* and *latency*
  - *Stages* are usually *independent* from one another and can be *parallelized*
  - The rendering *data undergoes various transformations* when passing through the pipeline

### The *high-level stages* in our pipeline are:

- *Tools stage* (offline): Geometry and surface properties (materials) are defined
- *Asset conditioning stage* (offline): The geometry and material data are processed by the asset conditioning pipeline (ACP) into an engine-ready format
- *Application stage* (CPU): Potentially visible mesh instances are identified and submitted to the graphics hardware along with their materials for rendering
- *Geometry processing stage* (GPU): Vertices are transformed and lit and projected into homogeneous clip space. Triangles are processed by the optional geometry shader and then clipped to the frustum
- *Rasterization stage* (GPU): Triangles are converted into fragments that are shaded, passed through various tests (z-test, alpha test, stencil test, etc.) and finally blended into the frame buffer

---

## The Rendering Pipeline (2/7)

### Overview of the rendering pipeline and the data transformations

*[Diagram: Complete rendering pipeline showing:
- **Tools** stage: Mesh + Materials + Textures → **ACP** (Asset Conditioning Pipeline)
- **Runtime pipeline** (in red dotted box):
  - **Application** stage: Mesh Instance + Submeshes + Materials + Textures → Vertices
  - **Geometry Processing** stage: Vertices → Triangles (with Materials/Textures input)
  - **Rasterization** stage: Triangles + Fragments → Pixels]*

---

## The Rendering Pipeline (3/7)

### The *GPU Pipeline*

- A GPU is designed to *maximize throughput* of the graphics pipeline
- Achieved through *massive parallelization* of tasks like vertex processing and per-pixel shading calculations
- Today's GPUs are also fully programmable
  - General-purpose GPU computing (GPGPU)

*[Diagram: Detailed GPU pipeline showing: Primitive Assembly → Vertex Shader → Geometry Shader → Clipping → Screen Mapping → Triangle Setup → Triangle Traversal → Early Z Test → Pixel Shader → Merge/ROP → Frame Buffer, with Stream Output branch and stage classifications (Programmable/Configurable/Fixed-Function)]*

---

## The Rendering Pipeline (4/7)

### *Vertex shader* (fully programmable)

- Handles transformation from model space to view space via the modelview transform
- The output of this stage is a fully transformed and lit vertex (in homogenous clip space)

### *Geometry shader* (fully programmable)

- Is capable of culling or modifying input primitives, and it can also generate new primitives

### *Stream output* (optional)

- Write data that has been processed up to this point in the back to memory (loop back), e.g. for hair rendering

### *Clipping* (fixed in function, but it is somewhat configurable)

- Chops off those portions of the triangles that straddle the frustum

### *Screen mapping* (fixed)

- Scales and shifts the vertices from homogeneous clip space into screen space

### *Triangle set-up* (fixed)

- The rasterization hardware is initialized for efficient conversion of the triangle into fragments

---

## The Rendering Pipeline (5/7)

### *Triangle traversal* (fixed)

- Each triangle is broken into fragments (rasterized)

### *Early z-Test* (configurable, not supported by all GPUs)

- Can discard occluded fragments early

### *Pixel shader* (fully programmable)

- Its job is to shade (light and otherwise process) each fragment
- Can also discard fragments, for example if they are deemed to be entirely transparent
- The input to this stage is a collection of per-fragment attributes (which have been interpolated from the vertex attributes by the triangle traversal stage)
- The output is a single color vector describing the desired color of the fragment

### *Merging / raster operations stage* (configurable)

- Responsible for various fragment tests including the depth test, alpha test and stencil test
- Then, the fragment color is blended (merged) with the color that is already present in the frame buffer

---

## The Rendering Pipeline (6/7)

### *Antialiasing*

- When a triangle is rasterized, its edges can look jagged; AA reduces this artifact
- **Super-sampled antialiasing (SSAA)**: The frame buffer is larger than the actual scene and is then *downsampled* (incredibly expensive technique!)
- **Multisampled antialiasing (MSAA)**: The coverage and depth tests are run for *N* points known as subsamples within each screen pixel
  - *N* is typically chosen to be 2, 4, 5, 8 or 16
  - Depth, stencil and color buffers are each *N* times as large as they would otherwise be
  - For each screen pixel, these buffers contain *N* "slots," one slot for each subsample
  - If at least one of the *N* tests indicates that the fragment should be drawn, the pixel shader is run once
  - The color obtained from the pixel shader is then stored only into those slots that correspond to the subsamples that fell inside the triangle
- **Coverage sample antialiasing (CSAA)**: Optimized MSAA by Nvidia
- **Morphological antialiasing (MLAA)**: Stair patterns are searched and filtered
  - *Fast approximate antialiasing (FXAA)* is an optimized version by Nvidia
- **Subpixel morphological antialiasing (SMAA)**: Combines MLAA and SSAA/MSAA

*[Diagrams: Pixel grid showing jagged edges, MSAA subsample patterns showing 2 of 4 subsamples inside triangle resulting in 50% pixel coverage, and 4 of 4 subsamples resulting in 100% coverage]*

---

## The Rendering Pipeline (7/7)

### The *application stage* drives the render pipeline

- *Visibility determination*
  - Frustum and/or occlusion culling
  - Portals or occlusion volumes
- *Submitting geometry* to the GPU for rendering
  - Ideally submit in an optimal order for alpha blending, minimal state changes, etc.
  - *Z-prepass*: Render the scene twice: the first time to generate the contents of the z-buffer as efficiently as possible and the second time to populate the frame buffer with full color information
- Controlling *shader parameters* and *render state*
  - Matrices, lights, texture bindings, addressing and filtering modes, time, z-test on/off, alpha options

### *Scene graphs* can help us to sort the geometry in the scene, either in front to back order for the z-prepass or in material order for full-color rendering

- Quadtree
- Octree
- Bounding sphere tree
- Binary space partitioning tree
- ...

*[Diagrams: Occlusion culling visualization showing camera frustum and occluded objects, quadtree subdivision grid, octree 3D space partitioning with labeled nodes (A, B, C, D₁, D₂) and camera frustum showing visibility determination, and BSP tree traversal diagram showing leaf nodes and draw order]*

---

## Advanced Lighting and Global Illumination (1/4)

### *Image-based lighting*: Lighting/shading techniques that make heavy use of image data

- *Normal mapping*
  - A *normal map* specifies a surface normal direction vector at each texel
  - A single flat triangle can be made to look as though it were constructed from millions of tiny triangles
- *Height mapping*
  - A *heightmap* encodes the height of the ideal surface above or below the surface of the triangle
  - *Bump mapping*: Heightmap is used as a cheap way to generate surface normals
  - *Parallax mapping*: Uses the information in a heightmap to artificially adjust the texture coordinates
  - *Displacement mapping*: Tessellating and then extruding surface polygons based on the heightmap

*[Images: Heightmap grayscale texture, brick wall diffuse texture with corresponding purple/blue normal map, and progression showing bump mapping, parallax mapping, and displacement mapping effects on a surface with spheres and pyramids]*

---

## Advanced Lighting and Global Illumination (2/4)

### *Specular/gloss maps*

- Encode high-detail specularity information in a special texture map (*specular map*)

### *Environment mapping*

- An *environment map* looks like a panoramic photograph of the environment
- We take the ray from the camera to the point *P* and reflect it about the surface normal at *P*
- Two most common formats are *spherical* environment maps and *cubic* environment maps

### *High dynamic range (HDR) lighting*

- Lighting is performed without clamping the resulting intensities arbitrarily
- Prior to display on-screen, a process called *tone mapping* is used to shift and scale the image's intensity range into the range supported by the display device

*[Images: Character model showing specular highlights, spherical and cubic environment map examples (panoramic landscape), HDR comparison showing HDR OFF vs HDR ON in brick corridor with light differences]*

---

## Advanced Lighting and Global Illumination (3/4)

### *Global illumination* refers to a class of lighting algorithms that account for light's interactions with multiple objects in the scene

- *Shadow rendering* (*shadow maps* or *shadow volumes* / *stencil shadows*)

*[Images: Shadow rendering examples showing light source, shadow volume, shadow map projection, and stencil shadow on character]*

- *Ambient occlusion* is a technique for modeling contact shadows
  - Independent of view direction and the direction of incident light (can be stored in a texture)
- *Reflections* (env map, mirror camera, etc.)
- *Caustics*: Projecting a (possibly animated) texture
- *Subsurface scattering*
  - Light is scattered beneath the surface, then reemerges at a different point

*[Images: Dragon model showing subsurface scattering, and car render demonstrating reflective surfaces]*

---

## Advanced Lighting and Global Illumination (4/4)

### *Deferred rendering*

- The majority of the lighting calculations are done in *screen space*, not *view space*
- We efficiently render the scene without worrying about lighting
- We store all the information we're going to need to light the pixels in a "deep" frame buffer known as the *G-buffer*
- We then use the information in the *G-buffer* to perform our lighting and shading calculations

### *Physically based shading / rendering*

- A physically based shading model attempts to approximate the ways in which light travels and interacts with materials in the real world (instead of artificial parameters like diffuse, ambient, or specular)
- PBR is using intuitive, real-world quantities measured in real-world units (e.g. *albedo*, *metallic*, *roughness*)

*[Images: Deferred rendering G-buffer layers showing different passes (depth, normals, albedo, lighting, etc.), and PBR material chart showing metallic vs roughness variations with spheres demonstrating different material properties]*

---

## Visual Effects and Overlays (1/3)

- The rendering pipeline we've discussed to this point is responsible primarily for rendering three-dimensional solid objects
- A number of specialized rendering systems are typically layered on top of this pipeline, responsible for rendering all kinds of special visual elements

### *Particle effects* (rendering amorphous objects like clouds of smoke, sparks, flame, ...)

- Large number of *semitransparent* or *translucent*, *camera-facing*, potentially *animated quads* that are *spawned* and *killed* continually

### *Decals*

- Relatively small pieces of geometry that is *overlaid* on top of the regular geometry

### *Skies*

- For games in which the player can look in any direction, we can use a *sky dome* or *sky box*

*[Images: Top-down view showing decal blood splatter with circular inset zoom, and various particle effect examples]*

---

## Visual Effects and Overlays (2/3)

### *Terrain*

- We usually want some kind of *dynamic tessellation* or other *level of detail (LOD)* system
- *Height field terrains* store heights in a map and are tessellated in a regular grid pattern
- Multiple textures are used to "paint" in grass, dirt, gravel and other terrain features

### *Water* (oceans, pools, rivers, waterfalls, fountains, jets, puddles, ...)

- Each type of water generally requires some specialized rendering technology
- For example, a waterfall might make use of specialized *water shaders*, scrolling textures, particle effects for mist at the base, a decal-like overlay for foam, and the list goes on
- Large bodies of water may require *dynamic tessellation* or other LOD methodologies similar to those employed in a terrain system
- Water systems sometimes interact with a game's rigid body dynamics system (flotation, force from water jets, etc.) and with gameplay (swimming, diving, etc.)

*[Images: Terrain heightmap and corresponding 3D terrain render, and water rendering examples]*

---

## Visual Effects and Overlays (3/3)

### *Overlays* (HUD, UI, menu, text, ...)

- Rendered as a primary scene with *orthographic projection* and *z-test disabled*
- *Text and Fonts* (sequence of character glyphs corresponding to a text string)
  - Characters are stored in a texture map known as a *glyph atlas*; rendered as *quads*
  - Font contains info about *u,v coordinates*, *kerning*, *offsets*, etc. for every glyph
  - Other approaches include *signed distance fields* and *Bézier curve outlines*

### *Full-screen post effects* (applied after rendering the scene)

- Typically implemented by passing the entire contents of the screen through a *pixel shader*
- *Motion blur*: Render a buffer of screen-space velocity vectors and using this vector field, selectively blur the rendered image (selectively or for the entire screen)
- *Depth of field blur*: Using the contents of the depth buffer to adjust the degree of blur applied at each pixel
- *Vignette*: The brightness or saturation of the image is reduced at the corners of the screen for dramatic effect (or simply use a texture overlay)
- *Colorization*: Manipulate the colors (e.g. leave only red, apply chromatic abberation, ...)

---

## Image Sources

All from 'Jason Gregory, "Game Engine Architecture", 3rd Edition, CRC Press, 2018' unless stated otherwise:

- https://clipartcraft.com/explore/translucent-vs-transparent-opaque-objects/
- https://www.slideserve.com/licia/22c-19-discrete-math-graphs
- https://en.wikipedia.org/wiki/Triangle_mesh
- https://wl6.fandom.com/wiki/Thomas%27_Wolfenstein_3D
- https://mcreator.net/wiki/my-obj-model-has-no-textures
- https://www.unknowncheats.me/forum/counterstrike-global-offensive/211769-bone-esp-maps.html
- https://toppng.com/show_download/268567/v-awp-css-counter-strike-source-transparent
- https://www.youtube.com/watch?v=Cz8F51nXE-c
- http://docs.mcneel.com/rhino/mac/help/en-us/index.htm#options/view_opengl.htm
- https://forum.finalclap.com/topic218.html
- http://spiralgraphics.biz/genetica/help/environment_maps_explained.htm
- https://www.moddb.com/engines/wtech/news/hdr-rendering-in-wtech
- https://manual.reallusion.com/Character_Creator_3/ENU/3/Content/Character_Creator_3/3/15_Multiple_Channel_Texture_Mapping/PBR/PBR.htm

---

*Transcribed from Theory of Game Development lecture slides*
