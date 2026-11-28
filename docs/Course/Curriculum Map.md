---
tags: [course]
---

# Curriculum Map

Back to [[Home]]. Stages and their gates are described in the [[Roadmap]]. Sources named here are listed in full in [[Sources]].

**Status:** ✍️ written and ready · 📋 planned, written when you get close.

Later lessons are planned and not yet written, on purpose. What they need to cover depends on what the gates before them show.

**Every lesson ends with engine work**, and every module ends with an engine step (`N.ME`). The engine is built from an empty `src/` starting in Lesson 0.1 (see [[How This Course Works#The engine is built from nothing]]). The *Engine work* column says what Plotweaver gets from each lesson. For planned lessons it's the current intention, and it's settled when the lesson is written.

## Stage 0 — The Machine

### Module A — Programs and bytes ✍️

| # | Lesson | You come out able to | Engine work |
|---|---|---|---|
| 0.1 | [[0.1 From notebook to executable]] | Explain what the compiler and linker produce, build and run from the terminal, read compiler errors | New `src/` layout, `build.bat` and `run.bat`, an SDL3 window, `SDL3.dll` handling |
| 0.2 | [[0.2 The debugger]] | Stop a program anywhere, step through it, read variables and the call stack, find a bug without print statements | `debug.bat` with a project file, the frame loop walked line by line, break on a chosen frame |
| 0.3 | [[0.3 Bits, bytes and integers]] | Read binary and hex, predict overflow, pack several values into one integer, use `bit_set` | The input system: keys and mouse as `bit_set`s, edges, focus loss |
| 0.4 | [[0.4 Floating point]] | Explain why floats are inexact, where precision runs out, and how to compare them | `Frame_Time` from the performance counter, the `dt` clamp, a frame limiter that doesn't drift |
| 0.5 | [[0.5 Addresses and pointers]] | Draw memory, take and follow addresses, explain value vs. pointer parameters | Explicit state instead of package variables, the `game` package, start-up and shut-down that can't crash, exit codes |
| 0.6 | [[0.6 Arrays, slices and strings]] | Explain what a slice is made of, predict aliasing, walk bytes of a UTF-8 string | Command-line options, the assets folder found from the exe, file loading |
| 0.6E | [[0.6E Engine step - Frame readout]] | Use a ring buffer, format text without allocating, hand text to C safely | A live frame-time readout (average and worst) in the title bar |
| Gate | [[Gate A - Hex dump]] | Build a hex dump tool and read a real binary file header with it | `tools/hexdump`, and the engine's little-endian byte readers |

### Module B — Memory 📋

| # | Lesson | You come out able to | Engine work |
|---|---|---|---|
| 0.7 | Structs and layout | Predict `size_of` and padding, order fields well, read a struct in the memory view | Measure and reorder the engine's structs (`Input` has 16-byte alignment) |
| 0.8 | The stack | Explain what a call does to memory, and why returning a pointer to a local is a bug | Audit every pointer the engine stores for what it points into |
| 0.9 | The heap and lifetimes | Allocate and free, name the owner of every allocation, find leaks and use-after-free with the tracking allocator | Tracking allocator in debug builds, a leak report at exit that fails loudly, an owner for every allocation so far |
| 0.10 | Build a dynamic array | Write your own growable array, and explain why growing it breaks pointers into it | The array goes into the engine's core package with tests |
| 0.11 | Arenas | Write an arena allocator, plug it into `context.allocator`, explain the temp allocator | A per-frame arena, reset at the end of every frame. A start-up arena for things that live forever |
| 0.12 | Pools and handles | Write a pool with a free list and generational handles that detect stale use | The engine's `Handle` type, which Stage 2's GPU resources will use |
| 0.12E | Engine step (to be named) | | Brings Module B together. Planned: a logger that writes to the console and a file without per-message allocation |
| Gate | Gate B — Entity table | A table of game entities on your own pool and arena, with tests and zero leaks | The entity table lives in `src/game` |

### Module C — Speed and structure 📋

| # | Lesson | You come out able to | Engine work |
|---|---|---|---|
| 0.13 | Measuring | Time code correctly, read a profile, state a result with its uncertainty | Timed scopes in the engine, feeding the readout |
| 0.14 | The cache | Explain why walking an array beats chasing pointers, and show it with a benchmark | A benchmark harness in `tools/` |
| 0.15 | Layout for speed | Compare array-of-structs with struct-of-arrays (`#soa`) on a real loop | Apply it to the entity table if the numbers say so |
| 0.16 | Enums, unions and state machines | Model "one of several things" and "what state am I in" as data | The app's own state machine (starting, running, paused, shutting down) |
| 0.17 | Errors | Use multiple return values, `or_return` and asserts, and decide which failures are bugs | Start-up errors as values, `assert`s for bugs, one error-handling policy for the engine |
| 0.18 | Packages and tests | Split a program into packages, write tests with `core:testing` | `test.bat`, tests for every engine package that has no window |
| 0.19 | Choosing a design | Run the seven-step method from [[Decisions]] on a small problem and write a decision record | A decision record for one real engine choice |
| 0.19E | Engine step (to be named) | | Brings Module C together |
| Gate | Gate C — The skill-test kernel | Plotweaver's d20, modifiers, advantage and plot die as a tested package, checked by simulation against exact probabilities | The rules kernel in `src/game/rules` |

## Stage 1 — Pixels from first principles 📋

Main sources: Gambetta, *Computer Graphics from Scratch*. Sokolov, *tinyrenderer*. 3Blue1Brown, *Essence of Linear Algebra*.

The software renderer is the lab work. The engine work is mainly the **math library** every later stage uses, in `src/engine/math`, with tests, column vectors and D3D's 0-to-1 depth ([[Decisions]] S5).

| # | Lesson | Engine work |
|---|---|---|
| 1.1 | A framebuffer: pixels, colour, getting an image on screen with SDL | The engine window shows a CPU framebuffer (replaced by D3D11 in Stage 2) |
| 1.2 | Lines, and why integers are enough | Debug lines into the framebuffer |
| 1.3 | Vectors: length, dot product, cross product, what each one tells you | Vector procedures in `engine/math` |
| 1.4 | Filling a triangle: edge functions and barycentric coordinates | |
| 1.5 | Matrices as machines that move points: scale, rotate, translate, compose | Matrix constructors in `engine/math` |
| 1.6 | Coordinate spaces: model, world, view | The engine's `Transform` |
| 1.7 | Perspective: projection, the divide by w, clip space | A D3D-correct projection matrix |
| 1.8 | The depth buffer | |
| 1.9 | Clipping and back-face culling | |
| 1.10 | Textures, and perspective-correct interpolation | |
| 1.11 | Light on a surface: normals and Lambert's law | |
| 1.12 | Rotation done properly: Euler angles, their failure, quaternions | Quaternions in `engine/math`, and in `Transform` |
| Gate | A lit, textured, spinning cube rendered by your own code | |

## Stage 2 — The GPU and the engine skeleton 📋

The graphics API is Direct3D 11 ([[Decisions]] S3). Every lesson here builds a piece of Plotweaver's real renderer, and the last column says which.

> [!warning] Being revised
> 2.1E and 2.1S were written on 2026-11-25 for the old engine (replacing its OpenGL code). Since 2026-11-28 the engine is rebuilt from nothing in Stage 0, so both will be rewritten before you reach Stage 2, to plug D3D11 into *your* window and loop. The rebuild drills 2.2 and 2.10 are no longer needed, because you'll have written that code yourself.

Main sources: Microsoft Learn, *Direct3D 11 Graphics* programming guide. Giesen, *A Trip Through the Graphics Pipeline*. The RenderDoc documentation. *learnopengl.com* for techniques, translated to D3D11 and HLSL. GEA chapters 1, 6, 8, 9, 10 and 11.2.

| # | Lesson | What Plotweaver gets |
|---|---|---|
| 2.1 | [[2.1 The GPU and D3D11]] ✍️ | Choosing the right GPU on a machine with several, the debug layer's messages, a leak report at shutdown |
| 2.1E | [[2.1E Engine step - D3D11 drives Plotweaver]] ✍️ | OpenGL removed. D3D11 owns the window: swap chain, resizing, the triangle through a vertex buffer, input layout and constant buffer, debug messages in the log |
| 2.1S | [[2.1S Engine starter - Models and light]] ✍️ | A starter that runs ahead: your asset packs' glTF models loaded with cgltf, a depth buffer, a perspective orbit camera, a sun and sky light, sRGB output. A small lit piece of village. Later lessons (2.8, 2.9, 2.11, 2.12, Stages 4 and 7) replace each piece with the full version |
| ~~2.2~~ | ~~Rebuild drill: the window, device and swap chain from a blank file~~ | Dropped: the window is yours from Stage 0 |
| 2.3 | Present, vsync, and how far the CPU runs ahead | A frame latency you chose, and DXGI's own debug messages |
| 2.4 | HLSL in depth: the two programs you wrote by hand in Stage 1 (decide [[Decisions#DL-03 Shader compilation and reload\|DL-03]]) | Shader hot reload, and a fallback shader when one breaks |
| 2.5 | Buffers and input layouts in depth | Plotweaver's real vertex format, with room for tangents (7.4) and skin weights (5.3), and index buffers |
| 2.6 | Seeing inside a frame with RenderDoc | The tool you'll use on every rendering bug from here on |
| 2.7 | Constant buffers in depth: frequency of update, packing, many objects | Per-frame, per-material and per-object data. Column vectors end to end ([[Decisions]] S5) |
| 2.8 | Textures: resources and views, samplers, mipmaps, sRGB | Texture loading ready for glTF materials in Stage 4 |
| 2.9 | State objects: depth, rasterizer, blend | A small fixed set of the states the game needs: opaque, alpha for surfaces and decals, additive for fire |
| ~~2.10~~ | ~~Rebuild drill: input and frame timing~~ | Dropped: input and timing are yours from Stage 0 |
| 2.11 | A tactical camera, and depth precision across a 500 m map | The CRPG camera (orbit, pan, zoom), and a reversed depth buffer that doesn't flicker in the distance |
| 2.12 | Meshes and a draw list: the renderer stops knowing what it draws | The one interface the game and the editor submit to |
| 2.13 | Debug drawing: lines, boxes, text | How you'll see paths, picking rays, navigation and AI in Stages 3 and 6 |
| 2.14 | Render targets: drawing into a texture | The editor viewport inside ImGui (Stage 3), click-to-select by object ID, the HDR buffer Stage 7 starts from |
| 2.15 | Layers: what belongs in `engine`, what belongs in `game` | No game names in `src/engine` |
| Gate | A world of lit, textured cubes with a CRPG camera, debug lines and text, and a frame-time readout. Zero debug-layer messages while running and zero live objects at exit. An oral walk through every D3D11 call | |

## Stage 3 — Graybox CRPG 📋

Main sources: Red Blob Games (grids, A\*). Nystrom, *Game Programming Patterns*. [[Plotweaver Rules Digest]].

| # | Lesson |
|---|---|
| 3.1 | Dear ImGui: immediate-mode UI, binding a C library, its D3D11 backend |
| 3.2 | Game state as plain data |
| 3.3 | Picking: from a mouse position to a ray to a point in the world |
| 3.4 | Grids and graphs |
| 3.5 | Pathfinding: breadth-first search, Dijkstra, A\* |
| 3.6 | Moving along a path (decide [[Decisions#DL-02 Movement model\|DL-02]]) |
| 3.7 | A party of n: selection, following |
| 3.8 | The turn loop as a state machine: Plotweaver fast and slow turns |
| 3.9 | Actions as data: Move and Strike (decide [[Decisions#DL-04 Data format and reload\|DL-04]]) |
| 3.10 | Attack tests, damage, deflect, health and focus |
| 3.11 | NPCs and the simplest possible enemy AI |
| 3.12 | Testing a game with no window |
| Gate | A fight someone else can play to the end |

## Stage 4 — Assets, world model and level editor 📋

Main sources: the glTF 2.0 specification. GEA chapters 7, 15, 16. Fabian, *Data-Oriented Design*.

| # | Lesson |
|---|---|
| 4.1 | Resource lifetimes and handles in the engine |
| 4.2 | Reading a glb by hand with your hex dump tool |
| 4.3 | Importing static meshes with cgltf |
| 4.4 | Textures and materials. Placeholders for broken assets |
| 4.5 | Entity storage: the decision lab ([[Decisions#DL-01 Entity storage\|DL-01]]) |
| 4.6 | Building the storage you chose |
| 4.7 | Transforms and hierarchies |
| 4.8 | Runtime type information: an inspector for any struct |
| 4.9 | Serialization: saving and loading a scene |
| 4.10 | The editor viewport, selection, gizmos |
| 4.11 | Undo and redo |
| 4.12 | Instancing: drawing a thousand copies cheaply |
| Gate | A village block built, saved, reloaded and fought in |

## Stage 5 — Animation system and editor 📋

Main sources: GEA chapter 12 and the [[GEA Index|animation concept notes]].

| # | Lesson |
|---|---|
| 5.1 | Skeletons: a hierarchy stored as a flat array |
| 5.2 | Skinning on paper: one vertex, two joints |
| 5.3 | Skinning on the GPU |
| 5.4 | Clips: keyframes, sampling, interpolation |
| 5.5 | Blending two poses. Why averaging rotations is delicate |
| 5.6 | Many clips at once: weights, crossfades, masks (decide [[Decisions#DL-09 Animation runtime shape\|DL-09]]) |
| 5.7 | Locomotion: blending by speed without sliding feet |
| 5.8 | The animation state machine |
| 5.9 | Events: telling the game when the sword lands |
| 5.10 | Root motion |
| 5.11 | The animation editor: timeline, events, state graph |
| 5.12 | Retargeting between skeletons (optional for the MVP) |
| Gate | Animated characters in the graybox fight, with damage on the hit frame |

## Stage 6 — Big world and verticality 📋

Main sources: Drepper, *What Every Programmer Should Know About Memory*. The Recast navigation papers and source. GEA chapters 4, 8, 16.4.

| # | Lesson |
|---|---|
| 6.1 | Profiling the CPU with spall. Profiling the GPU with D3D11 timestamp queries |
| 6.2 | Budgets (decide [[Decisions#DL-14 Frame budget\|DL-14]]) |
| 6.3 | Bounding volumes and frustum culling |
| 6.4 | Spatial structures: grids, trees |
| 6.5 | Level of detail |
| 6.6 | Threads, and one background loader (decide [[Decisions#DL-15 Threading\|DL-15]]) |
| 6.7 | Streaming a large map (decide [[Decisions#DL-07 Streaming unit\|DL-07]]) |
| 6.8 | Terrain |
| 6.9 | Voxelizing a level into walkable spans (decide [[Decisions#DL-05 Navigation for verticality\|DL-05]]) |
| 6.10 | Pathfinding across layers |
| 6.11 | Traversal links: jump, drop, climb |
| 6.12 | Flying and teleporting |
| 6.13 | The camera in a vertical world: roofs, floors, occluders |
| 6.14 | Editor tools for all of the above |
| Gate | The party crosses the map and three height levels inside the frame budget |

## Stage 7 — Light and air 📋

The target is the look of BG3, Dark Heresy and Order of the Sinking Star: a moving sun, many small warm lights, bounce light, and thick air. D3D11 has no hardware ray tracing, so every ray here is traced by your own compute shaders.

Main sources: Akenine-Möller et al., *Real-Time Rendering*. The Filament design document. *learnopengl.com* (PBR, shadows), translated to HLSL. Majercik et al., the DDGI paper. Sloan, *Stupid Spherical Harmonics Tricks*. Pharr, Jakob, Humphreys, *Physically Based Rendering* (for the path tracer).

| # | Lesson | What Plotweaver gets |
|---|---|---|
| 7.1 | What light is, in plain words: radiance, the rendering equation | The vocabulary for everything after |
| 7.2 | Linear colour, HDR render targets, tone mapping | An HDR frame, and one place where it becomes the image on screen |
| 7.3 | Physically based materials | glTF metallic-roughness materials that look right under any light |
| 7.4 | Normal mapping and tangent space | Detail on stone, wood and armour without more triangles |
| 7.5 | The sun: shadow maps | Sun shadows |
| 7.6 | Cascaded shadows for a 500 m map | Sharp shadows near the party and shadows to the horizon |
| 7.7 | Compute shaders: the GPU as NumPy | The tool behind 7.8, 7.11 and 7.12 |
| 7.8 | Many lights: torches and burning cells (decide [[Decisions#DL-08 Lighting architecture\|DL-08]]) | Dozens of local lights, culled per screen tile in a compute shader |
| 7.9 | Sky and time of day | A sky, and a sun that moves |
| 7.10 | Indirect light I: probes and spherical harmonics | Bounce light stored in a grid across the map, interiors darker than outside |
| 7.11 | Rays without RT hardware: a BVH walked in a compute shader | Your own ray tracer, for the bake and for dynamic updates |
| 7.12 | Indirect light II: the technique you chose (decide [[Decisions#DL-16 Indirect light\|DL-16]]) | Bounce light that follows time of day and fire |
| 7.13 | Reflections: screen-space and probes | Wet stone, polished metal, puddles from water surfaces |
| 7.14 | Fog, then volumetric fog | Light shafts through windows, torch glow in the air |
| 7.15 | Post-processing: bloom, ambient occlusion, anti-aliasing, colour grading | Contact shadows, a clean image, the final mood |
| 7.16 | Particles | Fire, steam and sparks for the G7 surface reactions |
| Gate | The big map at dusk with torches, fog, shadows and bounce light, inside budget | |

## Stage 8 — The Plotweaver systems 📋

Main sources: [[Plotweaver Rules Digest]]. GEA 14.6.2 and 16.8. Red Blob Games.

| # | Lesson |
|---|---|
| 8.1 | Conditions and statuses as data |
| 8.2 | Reactions and the ready action: interrupting a turn |
| 8.3 | Line of effect, range, cover |
| 8.4 | Area effects: shapes on cells |
| 8.5 | Surfaces as a field (decide [[Decisions#DL-06 Surface representation\|DL-06]]) |
| 8.6 | Reaction tables and chain reactions |
| 8.7 | Clouds, spread and decay |
| 8.8 | Elemental statuses on characters |
| 8.9 | Drawing surfaces and clouds |
| 8.10 | Enemy AI: scoring actions |
| 8.11 | The encounter editor |
| 8.12 | Exploration: interaction, skill tests, endeavors |
| 8.13 | NPC routines |
| 8.14 | Conversations: influence, focus, resisting |
| 8.15 | The dialogue editor (decide [[Decisions#DL-13 Scripting\|DL-13]]) |
| 8.16 | The game UI |
| Gate | Each system's tests and demo scene pass |

## Stage 9 — The MVP slice 📋

| # | Lesson |
|---|---|
| 9.1 | Building the slice map |
| 9.2 | A performance pass against the budget |
| 9.3 | Saving and loading a running game |
| 9.4 | Release builds and packaging |
| Gate | The acceptance walk-through in [[North Star and MVP]] |
