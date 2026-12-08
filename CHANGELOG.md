# Changelog

## 1.0.2+dev.4

- The local test build now plays the full-length **Bury the Light**, **The Duel**, and **Vergil Battle Themes 1–3**.
- Documented the soundtrack setup and added credits for the original recordings.

## 1.0.2+dev.3

- **All off** now disables Vergil's combat grunts and returns fights to the game's soundtrack. Track preferences are saved for when the soundtrack is enabled again.

## 1.0.2+dev.2

- Added **Random every fight**, which picks one installed track when a fight starts and keeps it through every round.
- Added a music mode that restores the game's soundtrack across every fight type.

## 1.0.2+dev.1

- Added optional fight music for Vergil with separate track choices for regular fights, campaign bosses, the Titan finale, and two offline Underworld categories.
- Each category can keep the game's original music.
- This test ZIP uses 30-second track previews so the defaults and custom routing can be tried in-game.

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
