# Changelog

## 1.0.3

- Reduced the model from **1,287 to 754 vertices (41% fewer)** and **1,986 to 1,155 triangles (42% fewer)** compared with **1.0.2**. Simplified the face, hair, and clothing meshes while keeping detail around the hands and elbows.
- Replaced part of the inner torso mesh with two rounded shapes. The collar, sleeves, visible coat layers, and animated coat tails are still part of the model.
- Smoothed bumps around the wrists and waist, rounded the knees, and refined the legs and soles across grounded stances and kicks.
- Added **Vergil portrait & name**, on by default. The portrait and localized fight name are applied in memory as a temporary save-safety workaround. They stay active for the whole session, including when you switch character looks. Turn the setting off and restart Eclipse to restore the default presentation or use another mod's portrait and name.
- Added a one-time cleanup for campaign saves marked by older versions of the mod. Open each affected save once with the updated mod enabled to clear the old saved portrait and name.
- Vergil's selected theme starts during the fight intro, carries across rounds, and loops when it ends. **Random every fight** keeps the same theme for that match.
- Fight music reacts to setting changes when combat resumes. If custom playback fails, the mod retries and restores the game's soundtrack, including DE128's Special Edition music when enabled.

## 1.0.2

- Reduced the model from **2,715 to 1,986 triangles (27%)** and **1,680 to 1,287 vertices (23%)**. Kept the face, hair, and animated coat tails.
- Refined the silhouette with fuller arms and legs, tapered cuffs, and rounder hands. Fixed the left wrist snapping during the unarmed idle animation.
- Matched the leg rig to Eclipse’s kick animations to reduce unnatural knee bends. Adjusted the trousers and boots to follow the new leg proportions.
- Included five full-length fight themes: **Bury the Light**, **The Duel**, and **Vergil Battle Themes 1–3**. Choose **By fight type**, **Random every fight**, or **Original game music** in the mod settings.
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
