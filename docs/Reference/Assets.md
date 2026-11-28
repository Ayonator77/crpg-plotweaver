---
tags: [reference, assets]
---

# Assets

Back to [[Home]]. These are the temporary assets you chose. They stand in until the game has its own art.

| Asset | Used for | Notes for the engine |
|---|---|---|
| **Universal Base Characters** (Quaternius) | Party members and humanoid NPCs | The reference skeleton. Every humanoid animation ends up playing on this rig |
| **Universal Animation Library 2** (Quaternius) | Idle, walk, run, attack, hit, death clips | Made for the Universal Base Characters rig. Check that on import, don't assume it |
| **Mixamo** (Adobe) | Extra animations | Arrives as FBX with `mixamorig:` bone names. Convert to glb in Blender. A different skeleton, so it needs retargeting (Lesson 5.12). Choose "In Place" or root motion on purpose |
| **Bestiary – Dungeon Monsters Kit** | Enemies | Likely one skeleton per monster. The animation system must handle many skeletons |
| **Medieval Village MEGAKIT** (Quaternius) | The slice map: buildings, props | Modular pieces that repeat. This is the instancing and grid-snapping test |
| **Modular Sci-Fi Megakit** (Quaternius) | A second look | Proves the engine isn't tied to one setting |
| **ambientCG** | Material textures | Use **NormalGL** maps, not NormalDX. The Color map is sRGB. Every other map is linear |

## What's downloaded (2026-11-25)

The packs live in `assets/models/` and `assets/textures/`, which are git-ignored. To set up a new machine, download them again from here. Every pack is CC0 (public domain): its licence file is in its folder.

| Pack | Folder | Version and size | Source |
|---|---|---|---|
| Medieval Village MegaKit | `assets/models/medieval_village_megakit/` | Standard (free), 176 models, 110 MB | opengameart.org/content/medieval-village-megakit |
| Modular Sci-Fi MegaKit | `assets/models/modular_scifi_megakit/` | Standard (free), 65 MB | opengameart.org/content/modular-sci-fi-megakit |
| Universal Animation Library 2 | `assets/models/universal_animation_library_2/` | Standard (free), 43 clips plus a mannequin, 38 MB | opengameart.org/content/universal-animation-library-2 |
| Universal Base Characters | `assets/models/universal_base_characters/` | Standard (free), 127 MB | quaternius.itch.io/universal-base-characters ("No thanks, just take me to the downloads") |
| ambientCG | `assets/textures/<name>/` | Ground054, PavingStones138, Planks037B, Rock030, WoodFloor051, at 1K PNG, 71 MB | ambientcg.com |

Not downloaded, because they need you:
- **Bestiary – Dungeon Monsters Kit** (quaternius.itch.io/bestiary-dungeon-monsters-kit) is paid, $20 minimum. It has 7 monsters on a humanoid rig compatible with the Universal Animation Library, and no animations of its own.
- **Mixamo** needs your Adobe account.

What the files are, checked with the inspector from [[2.1S Engine starter - Models and light|2.1S]]:
- **Form.** The Quaternius kits ship glTF as `.gltf` + `.bin` with separate `.png` textures, not `.glb` ([[Decisions]] S6 says `.glb`: yours to revisit). The Universal Animation Library is `.glb`. FBX and OBJ copies are in the packs too. Plotweaver ignores them.
- **Sizes.** Medieval Village pieces snap to a 2 m grid: floors are 2 × 2 m, walls are 2 m wide and 3 m tall. Each piece has one node with no transform.
- **Base colour.** Base colour factors are white. The colour is in the textures.
- **Characters.** The base characters are skinned, stand 1.81 m tall in a T-pose, and have identity node transforms.

## Pipeline

```mermaid
flowchart LR
    A[source asset] --> B["Blender<br/>(only if not already glTF)"]
    B --> C[".glb in assets/models/"]
    C --> D[engine import]
    D --> E[cached runtime asset]
```

glTF 2.0 binary (`.glb`) is the only format the engine reads (decision S6 in [[Decisions]]).

## Before trusting any pack

Do this once per pack, in Stage 4, with your hex dump tool and Blender:

- Which formats does it ship in, and what does its licence allow?
- Units and up axis. The engine is metres, Y up.
- For characters: the bone hierarchy, bone names, and the bind pose.
- For animations: which skeleton each clip targets, and whether clips move the root.
- For materials: which texture maps are present and how they're packed.

Two packs having matching bone names doesn't make them compatible. Open them and look.

## Where files go

```
assets/
  shaders/      HLSL (shader model 5.0), compiled as DL-03 decides
  models/       one folder per pack, glTF (git-ignored)
  textures/     one folder per ambientCG material (git-ignored)
  data/         game data (actions, conditions, encounters, dialogue)
```

Large binary assets don't go into git. You chose on 2026-11-25: `assets/models/` and `assets/textures/` are in `.gitignore`, and the table above records where to download each pack again.
