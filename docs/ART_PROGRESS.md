# A Stroke of Luck · production art pass

Work branch `feature/cl-18-full-pixel-art` from the local Meadow and Snow pilots on 8646d01. Destination is main including the earlier 18 commits. See the [screen comparisons and playtest notes](ART_REVIEW.md).

## Visual contract

Follow [Meadow](MEADOW_ART_GUIDE.md) and the Snow pilot. Keep the straight top-down grid, upright front silhouettes, upper-left warm highlights, dark navy single-pixel contours and small connected color clusters. Use hard transparency, nearest sampling and 48 px per 100 world units for tiles. Use visible bounds for objects. Keep the 1.6× pole fixed to the cup. Use deep teal shadows, ivory and gold accents and vermilion cloth, with blue steel and cranberry on Snow. Retain Jersey 10 and the approved wordmark.

Read the ball and aim dots first, then terrain breaks, moving danger, routes and cup. Keep decoration outside the banks. Check the entire camera path including the HUD and compare the white ball against ice during travel and impact.

## Baseline inventory

Main, Normal seeds 8675309 and 7919, 1920×1080 at 1.25×, holes 3/6/9/12/15/18. Also captured title, shop, tutorial, aim, shot and overview. Local evidence in Godot user data under art_full.

- Sprite layers include the ball, one tee, flag pair, pilot cup, fairway and green variants, wall and rim textures, material frames, pad, direction plate, pendulum and links, falling ice, rotating fire, landmarks and six scenic backgrounds.
- Godot builds continuous joins, checks cell adjacency, draws exposed lips, banks, elevation transitions, hazard warnings, aim dots, trails, particles and the original non-pilot cup. Preserve physical footprints and procedural timing.
- Title panorama and logo, eight equipment illustrations and glyphs including benefit and curse use textures. Controls, frames, type, offer content, tutorial cues, results and power meter are laid out or drawn by Godot.
- Meadow willow and flowers, Desert cactus and sandstone, Autumn maple and ochre, Snow spruce and slate, Swamp cypress and reeds, Volcanic basalt and embers.

## Subscription ledger

Opening balance 5000. Hard limits 4000 before polish and 4750 total. No USD fallback or other providers. All IDs are PixelLab object job receipts. The get_object checks incurred no generation charges. Local PNGs follow [PixelLab terms, section 1.3](https://www.pixellab.ai/termsofservice). See also the [Meadow](../assets/world/meadow_03/README.md) and [Snow](../assets/world/snow_12/README.md) pilot receipts, which predate this ledger.

| Batch | Tool | px | Estimate | Charged | ID |
|---|---|---|---:|---:|---|
| Shared | create_1_direction_object | 48×48 ×16 | 10 | 10 | e4a803ab-93dc-4265-a4ec-b470e96119ee |
| Meadow | create_1_direction_object | 64×64 ×16 | 10 | 10 | 4e60ee87-4d88-4aae-97f8-329da5dfd269 |
| Desert | create_1_direction_object | 64×64 ×16 | 10 | 10 | d37d0bab-3b05-49b6-b4ab-87858e8e863a |
| Autumn | create_1_direction_object | 64×64 ×16 | 10 | 10 | 9a83a48e-a97c-4fff-93f7-b234cfb6719e |
| Snow | create_1_direction_object | 64×64 ×16 | 10 | 10 | 9f4cccdc-7997-42c6-a5ea-8faaa000a353 |
| Swamp | create_1_direction_object | 64×64 ×16 | 10 | 10 | 461a615a-730a-4a1c-83e0-ffe76d31895f |
| Volcanic | create_1_direction_object | 64×64 ×16 | 10 | 10 | d737fdd6-5302-4f5c-8b67-502859383ec8 |
| Clubs | create_1_direction_object | 64×64 ×16 | 10 | 10 | fa188186-e3e2-4a97-825e-635ba74f0a87 |
| Gear | create_1_direction_object | 64×64 ×16 | 10 | 10 | e13fc596-6ff3-46d1-b073-3f082ae4d05b |
| Badges | create_1_direction_object | 64×64 ×16 | 10 | 10 | 1b94e8db-8cd3-4ee2-adbc-efb0840a31ac |
| Clubhouse | create_1_direction_object | 64×64 ×16 | 10 | 10 | d7761857-22c5-46e0-a9e1-86edf32d2b3d |
| Power | create_1_direction_object | 48×48 ×16 | 10 | 10 | cccc3bde-19a6-4994-a993-783bc63ca527 |

## Checkpoints

Baseline and shared gameplay complete. Checked Main on all six holes, including Autumn swing, tutorial cup and Snow warning. Selected shared frame 11. Kept the more readable ball, tee and circular spring pad.

Biome checkpoint complete. Checked each tee in Main. Selected source indices below. Trimmed transparent borders, recovering spill from adjacent rows on Swamp. Retained the pilot fence, flowers, timber and shrub. Generated 36 turf tiles and two water frames locally with `tools/world_art/paint_tiles.gd`.

```
Meadow2=meadow_landmark
Meadow4=birdhouse
Desert1=desert_landmark
Desert5=hoodoo
Desert11=agave
Desert14=prickly_pear
Autumn3=autumn_landmark
Autumn6=stump
Autumn8=leaves
Autumn13=pumpkins
Snow0=snow_landmark
Snow7=lodge
Swamp0=swamp_landmark
Swamp6=reeds
Swamp11=fungi
Swamp15=roots
Volcanic1=volcanic_landmark
Volcanic6=snag
Volcanic11=obsidian
Volcanic13=thorns
```

UI checkpoint complete. Reviewed title, tutorial, HUD and shop in Main. Selected Clubs0=overdrive_driver Clubs6=lucky_putter Clubs14=heavy_core Gear0=rangefinder_lens Gear5=sand_cleats Gear8=coin_magnet Gear15=gust_guard, Power7=power_club, Badges0=curse Badges6=coin Badges9=clover Badges15=shop Clubhouse3=clubhouse Clubhouse7=cart Clubhouse10=bag Clubhouse14=scorecard. The first club sheet contained cropped handles, so Power was a new design request. All eight icons use 80 px square canvases with transparent margins. Frame sources are in `tools/world_art/paint_frames.gd`. No additional generation planned. Balance confirmed at 4880 after 120 subscription generations, including zero polish spend.

Polish complete. Reduced trail and spark contrast near the shot, kept the aim geometry intact and added the missing 64 px Windows icon size. Retained the original terrain and equipment assets. No more PixelLab work is queued.

## Verification and handoff

- Repository verification passed on 2026-12-14. Godot imported the project, launched Main and passed all 269 GUT tests with 114,897 assertions. The level validator emitted expected warnings on invalid fixtures. The Windows icon generator also passed its six-size parity check.
- Checked 54 matched views per side across the two Normal seeds. Camera positions and zoom match. See the comparison table for the primary seed.
- Scripted shots reached the cup on all six sampled holes, including both through routes on Meadow, Snow, Swamp and Volcanic. See [route results](ART_REVIEW.md#scripted-route-checks) for individual stroke counts and the Snow impact occlusion.
- The app icon generator and tests cover six sizes, including 64 px. The UI settings test now creates its own directory on a fresh profile. Both focused suites passed all 19 tests with empty user data.
- Godot 4.7.2 launched Main with graphics. The production presentation review passed 1,467 checks at each of 1280x720 and 1920x1080. A Windows release exported and ran for 150 frames with dummy audio.
- Human review remains for first-time navigation, moving hazards at full speed, small displays, input, long sessions and sound. No physics, scoring or generation changes are intended.
