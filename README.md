# Vergil

> “Show me your motivation.”

Play as Vergil from *Devil May Cry 5* in Project Eclipse. The Son of Sparda brings his swept-back hair, sharp facial profile, and flowing split coat to the fight, with his own HUD portrait and voice.

<p align="center">
  <img src="https://raw.githubusercontent.com/heavens-mods/Character-Vergil/main/docs/media/vergil-anime.png" width="300" alt="Vergil holding Yamato overhead">
</p>

![Vergil 1.0.2 in unarmed stance, katana stance, and a high kick](https://raw.githubusercontent.com/heavens-mods/Character-Vergil/main/docs/media/vergil-model-preview.png)

**Version 1.0.2** reduces the model to **1,287 vertices and 1,986 triangles**, with fuller arms and legs and rounder hands. The left wrist moves smoothly in the unarmed stance, and the knees follow Eclipse’s kick animations more closely. The face, hair, and animated coat tails are preserved. [Full changelog](https://github.com/heavens-mods/Character-Vergil/blob/main/CHANGELOG.md)

## Install or update

1. In Project Eclipse **1.2.2**, open **Mods → Install ZIP** and select the **Character Vergil** ZIP.
2. If Vergil is already installed, choose **Replace mod**. Then choose **Apply & Restart**.
3. If you're installing for the first time, open **Mods → Characters**, select **Vergil**, and choose **Use**. Set **Armor: hidden** to show the full coat silhouette.

If you already use Vergil, your current selection picks up the optimized model automatically after the restart. Your save, gear, stats, and moves carry over. If you use an older `local.vergil` copy, disable it and select **Vergil** again after updating.

Vergil's portrait, name, and combat voice follow the selected look. Choosing another look restores your default HUD portrait and player name if Vergil had changed them.

## Mod settings

Open **Options → Mod settings → Vergil**. For phones, start with the default **512 X 512** portrait. Choose **1024 X 1024** for a sharper portrait and restart Eclipse to apply it.

**All switches → All off** turns off combat quotes, subtitles, grunts, and the Vergil soundtrack. Your track selections are kept for when you switch the soundtrack back on.

| Setting | Options |
| --- | --- |
| **Portrait resolution** | **512 X 512** by default. **1024 X 1024** uses the full-resolution artwork. Both draw at the same size in the HUD. |
| **Vergil combat quotes** | **On** by default. Plays English lines for critical hits, combos of 5–10, wins, and losses. |
| **Vergil subtitles** | **On** by default. Displays spoken lines in the game language. |
| **Vergil attack & hit grunts** | **On** by default. Plays Vergil's attack, jump, and hit grunts for the player in supported fights. |
| **Vergil voice volume** | **50%–200%**, default **100%**. Applies to quotes and Vergil-only grunts. |

Vergil's voice and subtitles play in supported offline fights, including Campaign, offline Underworld, and fights launched by the Eclipse Training Room mod. Versus and standard Dojo sparring use the game's own sounds. The selected character look is local to your device.

### Fight music

Fight music is optional. Add your own Ogg Vorbis copies using the filenames below and restart Eclipse. **Options → Mod settings → Vergil → Fight music** then lets you choose an installed track or **Original game music** for each category. Your choice applies from the next supported offline fight as Vergil.

**Music mode** defaults to **By fight type**. Choose **Random every fight** to pick one installed track at the start of each fight and keep it through all rounds. Choose **Original game music** to use the normal soundtrack across all fights.

| Fight | Default track | File under `assets/audio/music/` |
| --- | --- | --- |
| Regular fights, including tournaments and duels | Vergil Battle Theme 1 | `vergil_battle_1.ogg` |
| Campaign bosses | The Duel | `the_duel.ogg` |
| Campaign finale against Titan | Bury the Light | `bury_the_light.ogg` |
| Offline Underworld | Vergil Battle Theme 2 | `vergil_battle_2.ogg` |
| Late DE128 Underworld bosses | Vergil Battle Theme 3 | `vergil_battle_3.ogg` |

A category whose default track is missing uses the game's music.

## Credits

Vergil, *Devil May Cry*, and the character artwork belong to Capcom. Vergil is voiced by Dan Southworth. The 3D model comes from the *Punishing: Gray Raven × Devil May Cry 5* crossover by Kuro Games and Capcom, via the [Source Filmmaker port by Icarus Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3525897090).

- **Bury the Light** — music by Casey Edwards, vocals by Victor Borba, and drums by Anup Sastry. [Official soundtrack](https://store.steampowered.com/app/1426700/)
- **The Duel** — Casey Edwards. [Official track](https://music.apple.com/us/song/the-duel/1455567232)
- **Vergil Battle Themes 1–3** — Capcom Sound Team. The *Devil May Cry 3* soundtrack credits Tetsuya Shibata and Kento Hasegawa as composers. [Official soundtrack](https://store.steampowered.com/app/1426680/)
