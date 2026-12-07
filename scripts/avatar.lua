local sf2 = require("sf2")

local portrait = sf2.assets.sprite("sprites/vergil_portrait")
local button = sf2.assets.sprite("sprites/vergil_button")
local button_pressed = sf2.assets.sprite("sprites/vergil_button_pressed")

-- Vergil's face on the fight HUD. The player's round portrait is drawn from
-- the built-in hero portrait (core:ui/users/avatar_hero, a 1024x1024
-- circle-masked sprite at 200 pixels per unit), so this replaces that sprite
-- with a Vergil portrait built to the same profile: it lands in the round
-- slot at exactly the original size. The swap needs the core dependency the
-- mod already declares, applies everywhere the hero portrait is drawn, and
-- reverts when the mod is disabled.
sf2.assets.replace {
    target = "core:ui/users/avatar_hero",
    replacement = portrait,
}

-- A dojo button that names the fighter. Picking Vergil gives the player the
-- localized Vergil name on the fight HUD and the versus screen; picking
-- Shadow goes back. The avatar_hero choice now shows the Vergil portrait
-- through the replacement above, so what the player sees and picks matches.
sf2.profile.avatar_picker {
    id = "vergil_avatar",
    title = sf2.text.get("character.vergil:localization/fighter"),
    button = button,
    button_pressed = button_pressed,
    choices = {
        { avatar = "avatar_hero", name = sf2.text.get("character.vergil:localization/fighter"), rename = true },
        { avatar = "avatar_human", name = sf2.text.get("avatar.shadow"), rename = true },
    },
}

return {}
