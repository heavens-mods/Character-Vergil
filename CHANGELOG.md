# Changelog

## 1.0.2

- Reduced the model from **2,715 to 1,986 triangles (27%)** and **1,680 to 1,287 vertices (23%)**. Kept the face, hair, and animated coat tails.
- Refined the silhouette with fuller arms and legs, tapered cuffs, and rounder hands. Fixed the left wrist snapping during the unarmed idle animation.
- Matched the leg rig to Eclipse’s kick animations to reduce unnatural knee bends. Adjusted the trousers and boots to follow the new leg proportions.
- Added optional fight music with separate settings for regular fights, campaign bosses, the Titan finale, and offline Underworld. Choose **By fight type**, **Random every fight**, or **Original game music**. See the README for the five supported tracks and their filenames.
- **All off** now disables Vergil's combat grunts and restores the game's soundtrack, while keeping your track selections.

## 1.0.1

- Reduced Vergil's model from 5,080 to 2,715 triangles for lower rendering load on phones. Kept the original face mesh and animated coat tails.
- Added **Portrait resolution** in **Options → Mod settings → Vergil**. The default is **512 X 512**, with **1024 X 1024** available for more detail. Restart Eclipse after changing it.
- Switched combat quotes and grunts to mono PCM audio with a single playback instance at every volume. Subtitles reuse one HUD panel per fight.
- Vergil's HUD portrait, name, voice, grunts, and subtitles now follow the look selected in **Mods → Characters**. Other fighters retain their own voices.
- Deferred the profile's portrait and name update until a campaign screen has loaded.

## 1.0.0

- Play as Vergil with a restored facial profile, swept-back hair, and dynamic split coat tails.
- Added Vergil's HUD portrait and localized fighter name.
- Added English combat quotes with optional localized subtitles, combat grunts, and a volume setting.
- Prepared for Project Eclipse 1.2.1.
