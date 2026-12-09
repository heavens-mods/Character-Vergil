local sf2 = require("sf2")

local tracks = {
    { id = "vergil_battle_1", label = "Vergil Battle 1" },
    { id = "vergil_battle_2", label = "Vergil Battle 2" },
    { id = "vergil_battle_3", label = "Vergil Battle 3" },
    { id = "the_duel", label = "The Duel" },
    { id = "bury_the_light", label = "Bury the Light" },
}
local slots = {
    { id = "fights", default = "vergil_battle_1" },
    { id = "bosses", default = "the_duel" },
    { id = "finale", default = "bury_the_light" },
    { id = "underworld", default = "vergil_battle_2" },
    { id = "underworld_bosses", default = "vergil_battle_3" },
}

local original = { id = "original", label = sf2.text.get("setting.vergil_music_original") }
local choices = { original }
local clips, settings = {}, {}
local music_enabled, music_mode
for _, track in ipairs(tracks) do
    local path = "audio/music/" .. track.id
    if sf2.assets.exists(path) then
        clips[track.id] = sf2.assets.audio(path)
        choices[#choices + 1] = track
    end
end

if #choices > 1 then
    local group = sf2.text.get("setting.vergil_music")
    music_enabled = sf2.settings.toggle {
        id = "vergil_music_enabled",
        label = sf2.text.get("setting.vergil_music_enabled"),
        group = group,
        default = true,
    }
    music_mode = sf2.settings.choice {
        id = "vergil_music_mode",
        label = sf2.text.get("setting.vergil_music_mode"),
        group = group,
        choices = {
            { id = "categories", label = sf2.text.get("setting.vergil_music_categories") },
            { id = "random", label = sf2.text.get("setting.vergil_music_random") },
            original,
        },
        default = "categories",
    }

    for _, slot in ipairs(slots) do
        local id = "vergil_music_" .. slot.id
        settings[slot.id] = sf2.settings.choice {
            id = id,
            label = sf2.text.get("setting." .. id),
            group = group,
            choices = choices,
            default = clips[slot.default] and slot.default or "original",
        }
    end
end

local function category(fight)
    if fight.underworld or fight.mode == "raid" then
        -- DE128's late raid bosses, including their Hard Mode entries.
        if fight.id:match("^de128:fights/uw_boss_1[0-4]_") then return "underworld_bosses" end
        return "underworld"
    end
    if fight.id:match("^core:fights/zone_7/[^/]*boss_titan[^/]*/6$") then return "finale" end
    if fight.mode == "boss" or fight.mode == "final" then return "bosses" end
    if fight.mode ~= "dojo" then return "fights" end
end

local slot, random_track, requested_track, playing
local attempts = 0
local native_muted = false

local function mute_native(muted)
    if native_muted == muted then return end
    sf2.audio.set_game_volume { music = muted and 0 or 1 }
    native_muted = muted
end

local function stop_playback()
    if not playing then return end
    sf2.audio.stop(playing)
    playing = nil
end

local function select_track()
    local setting = settings[slot]
    if not setting or not sf2.settings.get(music_enabled) then return end
    local mode = sf2.settings.get(music_mode)
    if mode == "random" then
        random_track = random_track or choices[math.random(2, #choices)].id
        return random_track
    elseif mode == "categories" then
        return sf2.settings.get(setting)
    end
end

local function update()
    local track_id = select_track()
    if requested_track ~= track_id then
        stop_playback()
        requested_track, attempts = track_id, 0
    elseif playing and not sf2.audio.is_playing(playing) then
        stop_playback()
    end

    local clip = clips[track_id]
    if not clip then
        mute_native(false)
        return
    end
    if playing or attempts == 2 then return end

    local reason
    playing, reason = sf2.audio.try_play(clip, { clock = "game", loop = true, volume = 0.4 })
    mute_native(playing ~= nil)
    if playing then
        attempts = 0
    else
        attempts = attempts + 1
        if attempts == 2 then
            sf2.log.warn("Fight music could not play " .. track_id .. ": " .. tostring(reason))
        end
    end
end

local function stop()
    stop_playback()
    mute_native(false)
    slot, random_track, requested_track, attempts = nil, nil, nil, 0
end

local function prepare(fight_slot)
    stop()
    slot = fight_slot
    requested_track = select_track()
    -- Eclipse can start native music before the fight scene callback.
    mute_native(clips[requested_track] ~= nil)
end

local function on_tick(frame)
    if slot and frame % 30 == 0 then update() end
end

sf2.story.on("scene_enter", function(event)
    if event.scene == "fight" then
        update()
    else
        stop()
    end
end)
sf2.story.on("raid_map_enter", stop)
sf2.story.on("session", stop)

return { category = category, prepare = prepare, start = update, stop = stop, on_tick = on_tick }
