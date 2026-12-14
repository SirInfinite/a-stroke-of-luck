# Meadow art guide · Option C

**Read the shot first.** At 1.25×, find the ball, follow the aim dots, identify the hazards and trace both routes to the landing area. The flag should lead the eye to the cup after that. If decoration interrupts any of these reads, move it outside the bank, lower its contrast or remove it.

**Reference** · Normal, seed `8675309`, Meadow 03, 1920×1080. Compare the [tee before](references/meadow_03/before-tee.png) and [after](references/meadow_03/after-tee.png), then the [approach before](references/meadow_03/before-center2.png) and [after](references/meadow_03/after-center2.png). Check [aim](references/meadow_03/after-aim.png), [central water](references/meadow_03/after-center2roll.png), [outer approach](references/meadow_03/after-outer4roll.png) and [overview](references/meadow_03/after-map.png).

## Match the five approved sprites

Use a straight top-down grid with upright, front-facing props. Keep rails horizontal and poles vertical. Show depth through visible post tops and a shallow elliptical cup. Anchor each object at its feet. Keep the pole fixed while the cloth moves.

| 48×48 PNG · nearest filtering | Opaque bounds in source pixels | Approx. screen pixels at 1.25× |
|---|---:|---:|
| [Flag A](references/meadow_03/flag_a.png) / [B](references/meadow_03/flag_b.png) | 28×44 / 30×44 | 56×88 / 60×88 |
| [Cup](references/meadow_03/cup.png) | 34×17 | 36×24 at default radius |
| [Fence](references/meadow_03/fence.png) | 42×32 | 105×80 |
| [Buttercups](references/meadow_03/buttercups.png) | 37×41 | 46×51 |

**Light and edges.** Favor warm upper-left light. Pick out post caps, petal tops and the finial. Put shadows under rails, inside folds and beneath the far lip. Use a mostly one-pixel dark contour, solid color clusters and hard transparency. Let gaps separate leaves and rails. Keep texture sparse on playable ground and quiet around the cup.

**Meadow palette** · 14 opaque colors across the set, 7–10 per sprite. Keep the value hierarchy when changing biome hues.

| Role | Sampled sRGB |
|---|---|
| Ink and recesses | `#161A24` `#303238` |
| Wood and warm shadow | `#54372E` `#885037` `#BD7845` `#E4A457` |
| Foliage | `#1B3E34` `#376143` `#748737` `#AEC54A` |
| Flag folds and cloth | `#932E35` `#F04432` |
| Gold accents and ivory | `#FFCF43` `#FFEFBD` |

## What travels between biomes

- **Shared sprites** · Ball, tee, flag, pad and direction markers. Preserve their silhouettes. The pilot's cup sprite follows the existing opening. Other holes retain their drawn cup.
- **Local scenery** · Meadow — willow, pilot fence and buttercups. Desert — cactus. Autumn — maple. Snow — spruce. Swamp — cypress. Volcanic — basalt columns. Each biome also owns its backdrop, fairway, green and rim textures.
- **Keep procedural** · Route geometry, hazard placement, surface joins, exposed rims, banks, scenery placement, particles, aim prediction and hazard telegraphs. Never bake these into prop art.

**Next test · Snow.** Pale ground and ice put the white ball and aim dots under more pressure than Meadow. Check both against the ice edge before adding detail. Keep snow highlights off the shot line.

[Reusable PixelLab prompt and source notes](PIXELLAB_PROMPT.md) · [Live sprite catalog](../scripts/presentation/world_art.gd) · [Biome profiles](../scripts/biome_database.gd)
