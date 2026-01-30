# Episode 13: Rendering - Study Summary

## Overview

3D rendering is fundamental to game development. Understanding the rendering pipeline, triangle meshes, and illumination models is essential.

**Exam Relevance**: Focus on why triangles are used, tessellation, z-buffer, local vs global illumination, and the Phong model.

---

## Key Concepts

### Triangle Meshes (CRITICAL)

#### Why Triangles?

1. **Simplest** type of polygon
2. Always **planar** (4th vertex could break planarity)
3. **Remain triangles** under transformations (worst case: line segment)
4. **Hardware optimized** - all GPU hardware designed for triangle rasterization

**Historical:** Traced back to early 3D games (Wolfenstein 3D, Doom)

---

### Tessellation

**Tessellation:** Dividing surface into collection of triangles

**Problem:** Fixed tessellation makes silhouette edges look blocky

**Solutions:**
1. **Level of Detail (LOD):** Multiple mesh versions (LOD0, LOD1, ...) selected by camera distance
2. **Dynamic Tessellation:** Real-time subdivision (water, terrain)
3. **Progressive Meshes:** Auto-detessellate as object gets farther

**Goal:** Uniform triangle-to-pixel density regardless of distance

---

### Z-Buffer / Depth Buffer

**Purpose:** Stores depth information per pixel to determine visibility

**Function:** Determines what is in front of what
- Solves visibility problem
- Prevents rendering objects behind other objects

---

### Illumination Models

#### Local Illumination
- **Only direct lighting** considered
- Light: Emitted → Bounces once → Camera
- **Fast** but less realistic
- Objects don't affect each other's appearance

#### Global Illumination
- **Indirect lighting** included
- Light bounces multiple times before reaching camera
- Accounts for: Shadows, reflections, interreflection, caustics
- **Slow** but realistic
- Example: Unreal Engine 5's LUMEN

---

### Phong Model (Local Illumination - CRITICAL)

**Most common local lighting model** in game engines

**Three Components:**

1. **Ambient Term:** Overall lighting level of scene
2. **Diffuse Term:** Light reflected uniformly in all directions
3. **Specular Term:** Bright highlights on glossy surfaces

**Formula (simplified):**
**I** = (Ambient) + (Diffuse) + (Specular)

**Full equation:**
**I** = (**k**ₐ ⊗ **A**) + ∑ᵢ [**k**ᴅ(**N** · **L**ᵢ) + **k**ₛ(**R**ᵢ · **V**)ᵅ] ⊗ **C**ᵢ

**No math required for exam** - just conceptual understanding

---

### Coordinate Spaces

**Model Space:** Local coordinates (origin at center/feet, axes aligned with model)

**World Space:** Global coordinates (where objects are in the world)

**Mesh Instancing:** Same mesh appears multiple times with different transforms

---

### Textures

**Texture Maps:** Bitmapped images applied to surfaces

**Types:**
- **Diffuse/Albedo Map:** Surface color
- **Normal Maps:** Surface details (bumps)
- **Gloss Maps:** Shininess per texel
- **Environment Maps:** Reflections

**Texels:** Texture picture elements (vs screen pixels)

**Mipmapping:** Multiple resolution versions for different distances
- Prevents moiré patterns
- Maintains ~1:1 texel-to-pixel density

**Texture Filtering:**
- **Nearest Neighbor:** Closest texel
- **Bilinear:** 4 surrounding texels
- **Trilinear:** 2 mip levels
- **Anisotropic:** Trapezoidal region (best quality)

---

## Exam Focus Points

### Critical Facts to Memorize

**Triangles (Why):**
1. Simplest polygon
2. Always planar
3. Remain triangles under transformation
4. Hardware optimized

**Tessellation:**
- Dividing surface into triangles
- LOD systems for different distances
- Dynamic tessellation possible

**Z-Buffer:**
- Stores depth per pixel
- Determines visibility (what's in front)

**Illumination:**
- **Local:** Direct light only (fast)
- **Global:** Indirect light, multiple bounces (slow, realistic)

**Phong Model:**
- **Ambient** + **Diffuse** + **Specular**
- Most common local illumination model

**Textures:**
- **Mipmapping:** Multiple resolutions
- **Filtering:** Nearest, bilinear, trilinear, anisotropic

### Potential Exam Questions

- "Why are triangles the polygon of choice for 3D games?"
- "What is tessellation?"
- "What does the z-buffer do?"
- "What is the difference between local and global illumination?"
- "What are the three components of the Phong lighting model?"
- "What is mipmapping and why is it used?"

---

## Quick Reference

### Triangle Advantages

| Reason | Benefit |
|--------|---------|
| Simplest | Easy to process |
| Always planar | No non-planar issues |
| Stable transforms | Always triangle or line |
| Hardware optimized | GPU designed for them |

### Illumination Comparison

| Type | Bounces | Speed | Quality | Examples |
|------|---------|-------|---------|----------|
| **Local** | 1 (direct) | Fast | Lower | Phong model |
| **Global** | Multiple (indirect) | Slow | High | Shadows, reflections, LUMEN |

### Phong Components

**Ambient** → Overall scene lighting (base level)
**Diffuse** → Uniform reflection from direct light
**Specular** → Glossy highlights

### Texture Filtering Quality

Nearest < Bilinear < Trilinear < Anisotropic
(Speed)                              (Quality)
