local sf2 = require("sf2")

-- Vergil's face on the fight HUD. The player's round portrait is drawn from
-- the built-in hero portrait (core:ui/users/avatar_hero, a 1024x1024
-- circle-masked sprite at 200 pixels per unit), so this replaces that sprite
-- with a Vergil portrait built to the same profile - the whole photo inside
-- the circle, corners trimmed by the round mask - and it lands in the round
-- slot at exactly the original size. The swap needs the core dependency the
-- mod already declares, applies everywhere the hero portrait is drawn, and
-- reverts when the mod is disabled.
sf2.assets.replace {
    target = "core:ui/users/avatar_hero",
    replacement = sf2.assets.sprite("sprites/vergil_portrait"),
}

return {}
