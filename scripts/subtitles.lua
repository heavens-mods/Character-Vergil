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

-- One view per fight, opened on the first phrase and reused: the same static
-- HUD pattern the game's own mods use (background on a container root, text
-- changed with sf2.ui.update). Nothing animates at open time - the line is
-- simply there - and on_tick hides it when its hold time runs out. The
-- combat clock ticks 60 frames per active second and stands still during
-- pauses and round transitions, matching how the phrases themselves play.
local view = nil
local hide_at_frame = nil
local logged_active = false

local function is_open()
    return view ~= nil and sf2.ui.is_open(view)
end

local function close()
    if is_open() then
        sf2.ui.close(view)
    end
    view = nil
    hide_at_frame = nil
end

-- Show the subtitle for pool `pool_key`, clip `index`, at combat `frame`.
local function show(pool_key, index, frame)
    if not sf2.settings.get(enabled) then
        return
    end
    local pool = phrases[pool_key]
    local entry = pool and pool[index]
    if not entry then
        return
    end

    if not is_open() then
        view = sf2.ui.open {
            id = "vergil_subtitle",
            mount = "hud",
            placement = { anchor = "top", x = 0, y = 540 },
            root = {
                kind = "column",
                width = 680,
                height = 56,
                style = { background_color = "#191E28CC" },
                children = {
                    { id = "line", kind = "text", width = 680, height = 56,
                      text = entry.text,
                      style = { font_size = 25, text_align = "center",
                                text_color = "#EBE1CD" } },
                },
            },
        }
        if not logged_active then
            logged_active = true
            sf2.log.info("Vergil subtitles active")
        end
    else
        sf2.ui.update(view, "line", { text = entry.text, visible = true })
    end

    hide_at_frame = (frame or 0) + math.ceil(entry.hold * 60)
end

-- Called from the behavior's on_tick with the current combat frame.
local function on_tick(frame)
    if hide_at_frame and is_open() then
        if (frame or 0) >= hide_at_frame then
            sf2.ui.update(view, "line", { visible = false })
            hide_at_frame = nil
        end
    end
end

return {
    show = show,
    on_tick = on_tick,
    close = close,
}
