---
tags: [plan, progress]
---

# Progress

Back to [[Home]]. Update this page yourself when you finish a lesson or pass a gate.

## Where you are

**Stage 0, Module A, Lesson 0.2.** You're working through [[0.2 The debugger]]. Lesson 0.1's new *Engine work* section came after you'd done 0.1, so do it before 0.2's own engine work: it creates the new `src/`.

## The old engine (retired 2026-11-28)

Under the old plan, `src/` held about 790 lines of Odin: an SDL3 window with an OpenGL 4.3 context, input, frame timing, a shader-loaded triangle, a GL debug callback, a logger and tracking allocator, a `game` package and a transform. Much of it was typed from snippets, and its renderer was OpenGL, which Plotweaver no longer uses.

On 2026-11-28 you chose to delete it and rebuild the engine from nothing, lesson by lesson. It's kept under the git tag `old-engine`. `git show old-engine:src/main.odin` prints any old file without restoring it. `src/`, `assets/shaders/`, `run.bat` and `debug.bat` were removed. The new engine starts in [[0.1 From notebook to executable#Engine work — A new engine, from a blank file]].

## What was retired

- `PLOTWEAVER_PLAN.md` (the old milestone plan M0–M21 and decisions D1–D15). It is in git history at commit `ae22c07` if you want to read it. Its useful content moved into [[Roadmap]], [[Decisions]], [[Assets]] and the [[Curriculum Map]].
- `.local-roadmap.md` (an even older plan). Deleted.
- The session protocol where Claude delivered code for you to type. Replaced by [[How This Course Works]].

## Gates

| Gate | Self-test | Oral exam | Code review | Date |
|---|---|---|---|---|
| Stage 0 · Module A | ☐ | ☐ | ☐ | |
| Stage 0 · Module B | ☐ | ☐ | ☐ | |
| Stage 0 · Module C | ☐ | ☐ | ☐ | |
| Stage 1 | ☐ | ☐ | ☐ | |
| Stage 2 | ☐ | ☐ | ☐ | |
| Stage 3 | ☐ | ☐ | ☐ | |
| Stage 4 | ☐ | ☐ | ☐ | |
| Stage 5 | ☐ | ☐ | ☐ | |
| Stage 6 | ☐ | ☐ | ☐ | |
| Stage 7 | ☐ | ☐ | ☐ | |
| Stage 8 | ☐ | ☐ | ☐ | |
| Stage 9 | ☐ | ☐ | ☐ | |

## Lessons

| Lesson | Lab done | Engine work committed | Check passed | Explain-back written | Reviews (1 day · 1 week · 1 month) |
|---|---|---|---|---|---|
| 0.1 From notebook to executable | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 0.2 The debugger | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 0.3 Bits, bytes and integers | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 0.4 Floating point | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 0.5 Addresses and pointers | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 0.6 Arrays, slices and strings | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 0.6E Engine step: frame readout | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 2.1 The GPU and D3D11 (written early, take it in Stage 2) | ☐ | — | ☐ | ☐ | ☐ ☐ ☐ |
| 2.1E Engine step: D3D11 drives Plotweaver (to be rewritten) | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |
| 2.1S Engine starter: models and light (to be rewritten) | ☐ | ☐ | ☐ | ☐ | ☐ ☐ ☐ |

Add rows as new lessons are written.

## Log

| Date | What happened |
|---|---|
| 2026-11-16 | Plan and course reworked. New goals, MVP, roadmap and decisions. Vault moved to `docs/`. Stage 0 Module A written |
| 2026-11-25 | Switched the graphics API from OpenGL to Direct3D 11. Stage 2 and Stage 7 re-planned around Plotweaver's renderer, DL-03 replaced, DL-16 (indirect light) added. Lesson 2.1 written. Windows Graphics Tools installed for the debug layer |
| 2026-11-25 | Engine step 2.1E and starter 2.1S written. Free asset packs downloaded into `assets/` (git-ignored): see [[Assets]] |
| 2026-11-28 | Old engine retired (tag `old-engine`). Every lesson now ends with *Engine work* that builds the new engine from an empty `src/`. Engine sections added to 0.1–0.6, engine step [[0.6E Engine step - Frame readout]] written, Gate A now produces `tools/hexdump` and engine byte readers. Stage 2 rebuild drills dropped, 2.1E and 2.1S marked for rewrite. [[Question Log]] started |
