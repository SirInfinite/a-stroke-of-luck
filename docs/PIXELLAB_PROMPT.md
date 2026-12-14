# PixelLab prompt template

Use with the [Meadow guide](MEADOW_ART_GUIDE.md). Replace bracketed fields for each object. Check current cost and obtain approval before submitting any job.

## Object prompt

> Draw one [object] for [biome] in a warm, hand-pixeled top-down golf game. [Distinct silhouette and material]. Keep the visible shape about [width × height] pixels within a 48×48 transparent canvas. [Anchor point] sits at [source coordinates]. Match the straight course grid. Show upright forms from the front with a little top surface visible. Use upper-left light, small highlights on top planes, grouped shadows below, a mostly one-pixel dark ink contour and clean negative space. Limit the sprite to 7–10 colors from [palette]. Use broad clusters and a few material marks. Use hard alpha. No gradients, antialiasing, glow, ground tile, scenery, lettering, cast shadow across the course or gameplay indicators. [Role-specific instruction].

## Role-specific instructions

- **Flag** — Slim ivory pole, gold finial, vermilion swallowtail facing right with a single cream stripe. For a second pose change only the cloth. Register both poles to the same world point.
- **Cup** — Dark horizontal oval cut into the ground with a thin ivory rim and a shaded inner lip. No pole, turf or raised sides. Center the opening on the existing cup.
- **Bank prop** — Use [local material and muted hue]. Keep contrast below the flag. Avoid isolated white dots, arrows, hazard colors and silhouettes that imply a playable obstacle.

## PixelLab settings

Use `create_1_direction_object`, `view="top-down"`, `size=48`. Use `description` for the common style and `item_descriptions` for explicit variants. The 48 px review sheet has 16 slots. Fill each deliberately. Pass the palette as hex values. For another biome, substitute its material ramp while retaining the light direction, silhouette scale and contrast hierarchy.

Meadow palette for `palette`

```json
["#161A24", "#303238", "#54372E", "#885037", "#BD7845", "#E4A457", "#FFCF43", "#FFEFBD", "#932E35", "#F04432", "#1B3E34", "#376143", "#748737", "#AEC54A"]
```

## Reference record

The [saved originals](references/meadow_03/) are unchanged copies of the five installed PNGs and eight Godot captures. PixelLab object `a1b15ed9-2e69-4a9e-976d-d63fb4213b17` supplied frames 0, 1, 5, 10 and 15 respectively for flag A, flag B, cup, fence and buttercups. See [asset provenance](../assets/world/meadow_03/README.md).

The flag uses 1.6× world scale with pole bases at (13, 47) and (12, 47). Fence and flowers use 2× and 1×. The cup fits the original visual ellipse, 1.04 × radius wide and 0.68 × radius high. These dimensions describe artwork only. Compare at 1.25× gameplay zoom from the same camera before judging an overview.
