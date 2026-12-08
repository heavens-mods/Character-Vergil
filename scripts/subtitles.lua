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
--
-- The line itself lives in localizations/<language>.toml under the given key,
-- so the subtitle follows the game's language: Russian players read Russian,
-- Japanese players read Japanese, and English only when playing in English.
local phrases = {
    crit = {
        { key = "subtitle.crit.1", hold = 1.5 },
        { key = "subtitle.crit.2", hold = 1.5 },
        { key = "subtitle.crit.3", hold = 1.3 },
        { key = "subtitle.crit.4", hold = 1.6 },
        { key = "subtitle.crit.5", hold = 1.9 },
        { key = "subtitle.crit.6", hold = 1.6 },
    },
    combo_5 = {
        { key = "subtitle.combo_5.1", hold = 1.5 },
        { key = "subtitle.combo_5.2", hold = 1.9 },
    },
    combo_6 = {
        { key = "subtitle.combo_6.1", hold = 1.8 },
        { key = "subtitle.combo_6.2", hold = 2.2 },
    },
    combo_7 = {
        { key = "subtitle.combo_7.1", hold = 3.4 },
        { key = "subtitle.combo_7.2", hold = 3.1 },
    },
    combo_8 = {
        { key = "subtitle.combo_8.1", hold = 2.7 },
        { key = "subtitle.combo_8.2", hold = 2.3 },
    },
    combo_9 = {
        { key = "subtitle.combo_9.1", hold = 3.8 },
        { key = "subtitle.combo_9.2", hold = 3.4 },
    },
    combo_10 = {
        { key = "subtitle.combo_10.1", hold = 1.8 },
        { key = "subtitle.combo_10.2", hold = 2.4 },
        { key = "subtitle.combo_10.3", hold = 1.9 },
    },
    win = {
        { key = "subtitle.win.1", hold = 4.2 },
        { key = "subtitle.win.2", hold = 2.0 },
        { key = "subtitle.win.3", hold = 2.9 },
        { key = "subtitle.win.4", hold = 3.9 },
        { key = "subtitle.win.5", hold = 2.8 },
    },
    lose = {
        { key = "subtitle.lose.1", hold = 1.5 },
        { key = "subtitle.lose.2", hold = 2.1 },
        { key = "subtitle.lose.3", hold = 2.4 },
        { key = "subtitle.lose.4", hold = 1.4 },
        { key = "subtitle.lose.5", hold = 3.0 },
    },
}

-- Resolve every key to its text handle once, while the mod loads.
for _, pool in pairs(phrases) do
    for _, entry in ipairs(pool) do
        entry.text = sf2.text.get(entry.key)
    end
end

local band = sf2.assets.sprite("sprites/vergil_subtitle_band")
local view
local hide_at_frame

local function is_open()
    return view ~= nil and sf2.ui.is_open(view)
end

local function prepare()
    if not sf2.settings.get(enabled) then return false end
    if not is_open() then
        hide_at_frame = nil
        view = sf2.ui.open {
            id = "vergil_subtitle",
            mount = "hud",
            placement = { anchor = "top", x = 0, y = 540 },
            root = {
                id = "band",
                kind = "stack",
                width = 880,
                height = 56,
                visible = false,
                children = {
                    { id = "art", kind = "image", width = 880, height = 56, sprite = band },
                    { id = "line", kind = "text", width = 880, height = 56, text = "",
                      style = { font_size = 25, text_align = "center", text_color = "#EBE1CD" } },
                },
            },
        }
    end
    return view ~= nil
end

local function close()
    if is_open() then sf2.ui.close(view) end
    view = nil
    hide_at_frame = nil
end

local function hide()
    if not hide_at_frame then return end
    if is_open() then sf2.ui.update(view, "band", { visible = false }) end
    hide_at_frame = nil
end

local function show(pool_key, index, frame)
    local pool = phrases[pool_key]
    local entry = pool and pool[index]
    if not entry or not prepare() then return end

    local line = sf2.text.read(entry.text)
    if not line or line == "" then return end

    sf2.ui.update(view, "line", { text = line })
    if not hide_at_frame then
        sf2.ui.update(view, "band", { visible = true })
    end
    hide_at_frame = frame + math.ceil(entry.hold * 60)
end

return {
    prepare = prepare,
    show = show,
    on_tick = function(frame)
        if hide_at_frame and frame >= hide_at_frame then hide() end
    end,
    hide = hide,
    close = close,
}
