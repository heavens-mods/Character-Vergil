# Vergil

> “Show me your motivation.”

Play as Vergil from *Devil May Cry 5* in Project Eclipse. The Son of Sparda brings his swept-back hair, sharp facial profile, and flowing split coat to the fight, with his own HUD portrait and voice.

<p align="center">
  <img src="https://raw.githubusercontent.com/heavens-mods/Character-Vergil/main/docs/media/vergil-anime.png" width="300" alt="Vergil holding Yamato overhead">
</p>

![Vergil 1.0.3 in an unarmed stance, a katana slash, and a high kick](https://raw.githubusercontent.com/heavens-mods/Character-Vergil/main/docs/media/vergil-model-preview.png)

**Version 1.0.3** cuts the model down to **754 vertices, 1,155 triangles, and two internal torso capsules**. That is **41% fewer vertices and 42% fewer triangles** than the previous release, 1.0.2. The update smooths the silhouettes around the wrists, waist, and knees, keeps the split coat tails animated, and improves the boot fit in grounded stances. It also brings the save-safe portrait setting and fight music that starts during the intro and loops through the match. [Full changelog](https://github.com/heavens-mods/Character-Vergil/blob/main/CHANGELOG.md)

## Install or update

1. In Project Eclipse **1.2.2**, open **Mods → Install ZIP** and select the **Character Vergil** ZIP.
2. If Vergil is already installed, choose **Replace mod**. Then choose **Apply & Restart**.
3. If you're installing for the first time, open **Mods → Characters**, select **Vergil**, and choose **Use**. Set **Armor: hidden** to show the full coat silhouette.

If you already use Vergil, your current selection picks up the optimized model automatically after the restart. Your save, gear, stats, and moves carry over. If you use an older `local.vergil` copy, disable it and select **Vergil** again after updating.

## Mod settings

Open **Options → Mod settings → Vergil**. For phones, start with the default **512 x 512** portrait. Choose **1024 x 1024** for a sharper portrait and restart Eclipse to apply it.

**All switches → All off** turns off combat quotes, subtitles, grunts, the Vergil soundtrack, and the portrait and name override. The portrait and name change applies after restarting Eclipse. Your track selections are kept for when you switch the soundtrack back on.

| Setting | Options |
| --- | --- |
| **Vergil portrait & name** | **On** by default. Replaces Shadow's default portrait and display name for this session. Restart Eclipse after changing it. |
| **Portrait resolution** | **512 x 512** by default. **1024 x 1024** uses the full-resolution artwork. Both draw at the same size in the HUD. |
| **Vergil combat quotes** | **On** by default. Plays English lines for critical hits, combos of 5–10, wins, and losses. |
| **Vergil subtitles** | **On** by default. Displays spoken lines in the game language. |
| **Vergil attack & hit grunts** | **On** by default. Plays Vergil's attack, jump, and hit grunts for the player in supported fights. |
| **Vergil voice volume** | **50%–200%**, default **100%**. Applies to quotes and Vergil-only grunts. |

Vergil's voice and subtitles play in supported offline fights, including Campaign, offline Underworld, and fights launched by the Eclipse Training Room mod. Versus and standard Dojo sparring use the game's own sounds. The selected character look is local to your device.

### Portrait, name, and existing saves

**Vergil portrait & name** is on by default. It temporarily replaces Shadow's default portrait and fight name in memory to keep Vergil's localization key and portrait reference out of your save. This save-safety workaround applies for the whole game session, even if you select a different look. Turn it **Off** and restart Eclipse to show the default portrait and name or let another character mod supply them. Vergil's combat voice and fight music still follow the selected look.

If you're updating from **1.0.2 or earlier**, open each affected Campaign save once with the updated mod enabled before removing or disabling it. The mod clears the old portrait and name override from saves marked by the earlier version. This cleanup also runs with **Vergil portrait & name** set to **Off**.

### Fight music

Vergil comes with five full-length fight themes. The selected track starts with the fight intro and loops through the match. Open **Options → Mod settings → Vergil → Fight music** to choose a track or **Original game music** for each category. In a supported offline fight as Vergil, a change applies when combat resumes.

**Music mode** defaults to **By fight type**. Choose **Random every fight** to pick one installed track per fight and keep it through all rounds. **Original game music** hands playback back to Eclipse, including DE128's Special Edition tracks when enabled.

| Fight | Default track | File under `assets/audio/music/` |
| --- | --- | --- |
| Regular fights, including tournaments and duels | Vergil Battle Theme 1 | `vergil_battle_1.ogg` |
| Campaign bosses | The Duel | `the_duel.ogg` |
| Campaign finale against Titan | Bury the Light | `bury_the_light.ogg` |
| Offline Underworld | Vergil Battle Theme 2 | `vergil_battle_2.ogg` |
| Late DE128 Underworld bosses | Vergil Battle Theme 3 | `vergil_battle_3.ogg` |

A category whose default track is missing uses the game's music.

## Credits

Vergil, *Devil May Cry*, and the character artwork belong to Capcom. Vergil is voiced by Dan Southworth. The 3D model comes from the *Punishing: Gray Raven x Devil May Cry 5* crossover by Kuro Games and Capcom, via the [Source Filmmaker port by Icarus Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3525897090).

- **Bury the Light** — music by Casey Edwards, vocals by Victor Borba, and drums by Anup Sastry. [Official soundtrack](https://store.steampowered.com/app/1426700/)
- **The Duel** — Casey Edwards. [Official track](https://music.apple.com/us/song/the-duel/1455567232)
- **Vergil Battle Themes 1–3** — Capcom Sound Team. The *Devil May Cry 3* soundtrack credits Tetsuya Shibata and Kento Hasegawa as composers. [Official soundtrack](https://store.steampowered.com/app/1426680/)
