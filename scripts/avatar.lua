local sf2 = require("sf2")
local character = require("character")

if type(sf2.profile.character) ~= "function" or type(sf2.profile.set_avatar) ~= "function" then
    return {}
end

-- shortcut: the profile API only accepts core portrait names. Use the dormant
-- Nova art slot until the API can select a mod-owned sprite directly.
local portrait = "character_nova"
local vergil = { avatar = portrait, name = sf2.text.get("fighter") }
local shadow = { avatar = "avatar_hero" }

local resolution = sf2.settings.choice {
    id = "vergil_portrait_resolution",
    label = sf2.text.get("setting.vergil_portrait_resolution"),
    choices = {
        { id = "512", label = "512 X 512" },
        { id = "1024", label = "1024 X 1024" },
    },
    default = "512",
    restart = true,
}

local sprite = sf2.settings.get(resolution) == "1024" and "sprites/vergil_portrait_hd" or "sprites/vergil_portrait"
sf2.assets.replace {
    target = "core:ui/users/" .. portrait,
    replacement = sf2.assets.sprite(sprite),
}

sf2.state.register { version = 1, fields = { vergil_avatar_applied = false } }

local last_synced

local function sync_avatar()
    local selected = character.is_selected()
    if selected == last_synced then return end

    local previously_applied = sf2.state.get("vergil_avatar_applied") == true
    if selected or previously_applied then
        if not sf2.profile.set_avatar(selected and vergil or shadow) then return end
        if selected ~= previously_applied then
            sf2.state.set { vergil_avatar_applied = selected }
        end
    end
    last_synced = selected
end

sf2.story.on("session", function()
    -- The profile can be read here, but persist the portrait after a screen opens.
    last_synced = nil
end)

sf2.story.on("scene_enter", function(event)
    if event.scene ~= "fight" then sync_avatar() end
end)

return {}
