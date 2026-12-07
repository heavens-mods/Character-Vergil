## 1.8.0

- Every translated line is rewritten for the fight it appears in: Vergil duels one opponent, so all 29 lines now address a single foe (singular you-forms throughout) and read as combat trash-talk, not bookish prose. The famous lines follow the fandom renderings - the Russian reads «Покажи мне свою мотивацию», the Simplified Chinese uses the official 干劲 phrasing (让我看看你的干劲 / 这下我有点干劲了 / 中大奖啰 / 安息吧), the Japanese keeps モチベーション and もっと力が欲しい.
- The Russian name is corrected to **Вергилий** (the Russian Devil May Cry wiki's form), and the Japanese to **バージル**, matching the mod's own Japanese localization; the name patch had drifted from both.

## 1.7.2

- Fixed the mod dying on the game's 1.2 update: the mod loader now runs scripts in the Luau sandbox, where pcall does not exist, and the name patch's pcall wrapper aborted the whole entrypoint - taking the model, the name and the portrait down together. The patch now lists the game's twelve languages directly (each carries both name keys), with no pcall anywhere.

## 1.7.1

- The fight-HUD portrait is replaced with the finished Vergil disc art: the black-circle piece with the Yamato sweeping long past the round frame, fitted whole into the sprite so the full blade, tip included, reaches toward the far edge of the portrait.

## 1.7.0

- Subtitles now follow the game's language: all 29 spoken lines are translated into German, Italian, French, Portuguese, Spanish, Turkish, Russian, both Chinese variants, Japanese and Korean (plus Romanian), so English subtitles appear only when playing in English. The ink band measures the translated line - counting characters, not bytes, so Cyrillic and CJK bands fit their words too.
- The katana now truly extends past the portrait: the blade's own artwork continues from the photo through the round frame to the far edge of the sprite at full width, with only the final point generated - a long, proportionate katana reach instead of the small tip stub of 1.6.0.
- Scrubbed the last text remnants (letter shadows) from the portrait's top area, and added the missing Traditional Chinese localization file.

## 1.6.0

- The fighter is now called **Vergil** instead of Shadow, everywhere the game names the player: versus screen, fight results and story lines. Patched through the game's own text in all 12 built-in languages (`VERGIL`, `ВЕРГИЛ`, `维吉尔`, `維吉爾`, `버질`, `VERGİL`), so the name follows the player's language; disabling the mod restores Shadow.
- New fight-HUD portrait: the round avatar is now the anime-style Vergil with the Yamato across his face, drawn at the original portrait's own size (a touch smaller than 1.5.x), and the katana's tip - generated clean, steel with cyan edge glow - extends past the round frame like the bosses' portraits do.
- Subtitles: the ink band now fits the length of the words instead of one fixed strip, its ends fade out softly instead of ending in a hard rectangle, and the background hides together with the line instead of lingering after the words vanish.

## 1.5.1

- Fixed fights failing to start: the portrait sprite descriptor used unbracketed pivot values, which the sprite parser rejected ("Expected numeric array"), crashing the avatar picker build and blocking entry into any fight. Arrays are now written as the parser expects.
- Removed the avatar picker's dojo button and its art - no extra icon in the dojo.
- The fight-HUD portrait now shows the whole photo inside the round mask instead of a zoomed crop.

## 1.5.0

- Vergil's portrait now sits on the fight HUD: the built-in hero portrait is swapped for a round Vergil portrait cut to the original's own 1024px profile, so it lands in the round slot at the same size. Applies everywhere the hero portrait is drawn; disable the mod to restore it.
- New round **Vergil** button in the dojo: pick Vergil and the fight HUD and versus screen call you Vergil, localized in all 12 built-in Eclipse languages; pick Shadow to go back.
- Rebuilt combat subtitles so they actually show in fights: the band is now a plain static HUD view of the kind the game's own mods use (background on the container root, text swapped with ui.update), appearing at once instead of relying on alpha tweens that never rendered in combat, and hiding on the combat clock in on_tick. On-screen time still follows each phrase's audio length.
- README: hero portrait and fighter-name walkthrough.

## 1.4.1

- Fixed combat subtitles never appearing: the ink band's background was set on the text widget, which the UI engine rejects ("Use a container for a text or image background"), aborting the subtitle callback on every phrase. The band is now a proper stack container that carries both the background and the text, and the fade tweens that container so band and line appear and vanish as one unit.

## 1.4.0

- Added **Vergil subtitles**: every spoken phrase now shows as a styled in-fight subtitle (parchment text on a translucent ink band) that fades in and out, staying on screen in proportion to the length of the line. All 29 quote lines transcribed from the source material, including combo taunts, victory and defeat lines. Turn it off with the new **Vergil subtitles** setting.
- Voice, subtitles and grunts now attach to every offline fight the game allows, instead of a fixed mode list: bosses, duels, Underworld, ascension, periodic events, and other mods' fights such as the Eclipse Training Room all get Vergil's voice.
- Each fight logs `Vergil combat voice active for fight <id>` to the game log, making it easy to confirm the voice is running in a given mode.

## 1.3.0

- Renamed to `character.vergil` release identity (replaces the `local.vergil` development builds).
- Added authentic attack, jump and hit grunts: 16 sword-swing exhales, jump breaths, hit grunts and a KO cry, played only on your fighter with a cooldown system.
- Added **Vergil attack & hit grunts** setting: **On (Vergil only)** (default), **Replace all male grunts** (swaps the built-in male attack, jump, hit and KO sounds everywhere, including Dojo and Local Versus), or **Off**.

## 1.2.0

- Re-mastered all voice lines ~2.2x louder (vocal compression, presence, limiter).
- Added the **Vergil voice volume** setting (50–200%).
- Expanded the quote pool to 29 lines with two or three variants per combo tier.

## 1.1.0

- Added the English combat voice system: random quotes on critical hits (6), combo tiers 5-10, victory (5) and defeat (5), with a single voice channel and no immediate repeats.

## 1.0.0

- Initial release. Vergil replaces Shadow's silhouette: swept-back hair, athletic Son of Sparda build, raised collar, calf-length split coat tails on native `<Dynamic>` spring bones, gloved fists and buckled boots.
