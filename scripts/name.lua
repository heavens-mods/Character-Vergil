local sf2 = require("sf2")

-- The hero's name. The default warrior template is SHADOW, and every screen
-- that names the player - the versus intro, the fight HUD, story lines - reads
-- it from the game's own text keys NAME_SHADOW and Shadow. Patch both in every
-- language the game ships, so the name follows the player's language the way
-- the original did. Disabling the mod restores SHADOW everywhere.
--
-- The languages are listed directly, and every one of them carries both keys,
-- so a patch cannot miss its target. The game's script sandbox (Luau) has no
-- pcall, so guessing at languages the game does not carry would take the whole
-- mod down; a locale another mod adds simply reads the patched English line.
local names = {
    eng = "VERGIL", ger = "VERGIL", ita = "VERGIL", fra = "VERGIL",
    por = "VERGIL", spa = "VERGIL", tur = "VERGİL",
    rus = "ВЕРГИЛ",
    chn = "维吉尔", chn_tr = "維吉爾", jpn = "VERGIL", kor = "버질",
}

for _, language in ipairs({ "eng", "ger", "ita", "fra", "por", "spa",
                            "tur", "rus", "chn", "chn_tr", "jpn", "kor" }) do
    local name = names[language]
    sf2.text.patch {
        target = "core:localization/NAME_SHADOW",
        language = language,
        value = name,
    }
    sf2.text.patch {
        target = "core:localization/Shadow",
        language = language,
        value = name,
    }
end

return {}
