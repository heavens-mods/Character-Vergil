local sf2 = require("sf2")

local portrait_and_name = sf2.settings.toggle {
    id = "vergil_portrait_and_name",
    label = sf2.text.get("setting.vergil_portrait_and_name"),
    description = sf2.text.get("setting.vergil_portrait_and_name_description"),
    default = true,
    restart = true,
}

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

if sf2.settings.get(portrait_and_name) then
    local sprite = sf2.settings.get(resolution) == "1024" and "sprites/vergil_portrait_hd" or "sprites/vergil_portrait"
    sf2.assets.replace {
        target = "core:ui/users/avatar_hero",
        replacement = sf2.assets.sprite(sprite),
    }

    if sf2.text
        and type(sf2.text.patch) == "function"
        and type(sf2.text.languages) == "function"
        and type(sf2.text.read) == "function"
    then
        local name_handle = sf2.text.get("fighter")
        for _, language in ipairs(sf2.text.languages()) do
            local value = sf2.text.read(name_handle, language)
            if type(value) ~= "string" or value == "" then
                value = sf2.text.read(name_handle, "eng")
            end
            if type(value) == "string" and value ~= "" then
                sf2.text.patch {
                    target = "core:localization/NAME_SHADOW",
                    language = language,
                    value = value,
                }
            end
        end
    end
end

-- Legacy save migration: earlier versions wrote character_nova and this mod's
-- localization key into the save via sf2.profile.set_avatar, leaving an
-- unresolved key if the mod was later disabled. Reset any previously persisted
-- override back to Shadow's built-in avatar/name once per save.
sf2.state.register { version = 1, fields = { vergil_avatar_applied = false } }

if type(sf2.profile.set_avatar) == "function" then
    local migrated = false

    local function migrate_legacy_avatar()
        if migrated then return end
        if sf2.state.get("vergil_avatar_applied") ~= true then
            migrated = true
            return
        end
        if not sf2.profile.set_avatar { avatar = "avatar_hero" } then return end
        sf2.state.set { vergil_avatar_applied = false }
        migrated = true
    end

    sf2.story.on("session", function()
        -- The profile can be read here, but persist the reset after a screen opens.
        migrated = false
    end)

    sf2.story.on("scene_enter", function(event)
        if not event or event.scene ~= "fight" then
            migrate_legacy_avatar()
        end
    end)
end

return {}
