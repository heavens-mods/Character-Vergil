local sf2 = require("sf2")

local enabled = sf2.settings.toggle {
    id = "vergil_subtitles",
    label = sf2.text.get("setting.vergil_subtitles"),
    description = sf2.text.get("setting.vergil_subtitles_description"),
    default = true,
}

-- Subtitles for Vergil's spoken phrases, one entry per clip in the same order
-- the pools load in voice.lua. `hold` is how long the line stays readable:
-- each clip's own audio length plus a moment to read, so short quips flash
-- briefly and long boasts linger. Grunt pools have no entry, so exertions,
-- breaths and hits never subtitle.
local phrases = {
    crit = {
        { text = "Scum.",               hold = 1.5 },
        { text = "Be gone.",            hold = 1.5 },
        { text = "Too slow.",           hold = 1.3 },
        { text = "Time to die.",        hold = 1.6 },
        { text = "Don't get so cocky.", hold = 1.9 },
        { text = "You trash.",          hold = 1.6 },
    },
    combo_5 = {
        { text = "Too easy.",           hold = 1.5 },
        { text = "You're going down.",  hold = 1.9 },
    },
    combo_6 = {
        { text = "Are you even trying?", hold = 1.8 },
        { text = "Kneel before me.",     hold = 2.2 },
    },
    combo_7 = {
        { text = "Show me your motivation.", hold = 3.4 },
        { text = "I'm motivated.",           hold = 3.1 },
    },
    combo_8 = {
        { text = "Now I'm a little motivated.", hold = 2.7 },
        { text = "No one will stand in my way.", hold = 2.3 },
    },
    combo_9 = {
        { text = "My power shall be absolute.",     hold = 3.8 },
        { text = "I will not allow you to triumph.", hold = 3.4 },
    },
    combo_10 = {
        { text = "Jackpot.",         hold = 1.8 },
        { text = "I need more power.", hold = 2.4 },
        { text = "Lights out.",      hold = 1.9 },
    },
    win = {
        { text = "Might controls everything.",                hold = 4.2 },
        { text = "Rest in peace.",                            hold = 2.0 },
        { text = "You dared to challenge a son of Sparda.",   hold = 2.9 },
        { text = "This barely even counts as a warm-up.",     hold = 3.9 },
        { text = "This shall be your grave.",                 hold = 2.8 },
    },
    lose = {
        { text = "Impossible.",             hold = 1.5 },
        { text = "I won't fall again.",     hold = 2.1 },
        { text = "Is this the end?",        hold = 2.4 },
        { text = "Not yet.",                hold = 1.4 },
        { text = "What form of power is this?", hold = 3.0 },
    },
}

local FADE_IN = 0.22
local FADE_OUT = 0.45

local current_view = nil

local function close()
    if current_view then
        if sf2.ui.is_open(current_view) then
            sf2.ui.close(current_view)
        end
        current_view = nil
    end
end

-- Show the subtitle for pool `pool_key`, clip `index` (1-based), in the order
-- the pools load. Called only after the phrase actually started playing.
local function show(pool_key, index)
    if not sf2.settings.get(enabled) then
        return
    end
    local pool = phrases[pool_key]
    local entry = pool and pool[index]
    if not entry then
        return
    end

    close()

    local view = sf2.ui.open {
        id = "vergil_subtitle",
        mount = "hud",
        placement = { anchor = "bottom", y = -72 },
        root = { kind = "stack", width = 680, height = 56, children = {
            { id = "line", kind = "text", width = 680, height = 56,
              text = entry.text, alpha = 0, y = -10,
              style = { font_size = 25, text_align = "center",
                        text_color = "#EBE1CD", background_color = "#191E28CC" } },
        } },
    }
    current_view = view

    sf2.ui.tween(view, "line", { alpha = 1, y = 0 }, FADE_IN, { ease = "out" })
    sf2.ui.tween(view, "line", { alpha = 0 }, FADE_OUT,
        { delay = entry.hold - FADE_OUT, ease = "in" })
end

return {
    show = show,
    close = close,
}
