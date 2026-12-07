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

-- The ink band behind the line, a sprite with soft alpha-faded ends, so the
-- background fades out at its edges instead of ending in a hard rectangle.
local band = sf2.assets.sprite("sprites/vergil_subtitle_band")

-- Approximate the width the line takes at font size 25, so the band fits the
-- words: narrow and wide letters are weighted, padding is added, and the
-- result stays within the sprite's reach. Walks UTF-8 by its byte lead so
-- Cyrillic lines and CJK lines measure in characters, not bytes.
local char_w = {
    [" "] = 7, ["."] = 6, [","] = 6, ["'"] = 4, ["!"] = 5, ["?"] = 6,
    ["-"] = 8, [":"] = 6, [";"] = 6,
    i = 6, j = 6, l = 6, t = 7, f = 7, r = 7, I = 7,
    m = 17, w = 16, M = 17, W = 18,
    ["0"] = 14, ["1"] = 14, ["2"] = 14, ["3"] = 14, ["4"] = 14,
    ["5"] = 14, ["6"] = 14, ["7"] = 14, ["8"] = 14, ["9"] = 14,
}

local function line_width(text)
    local w = 64
    local i, n = 1, #text
    while i <= n do
        local b = text:byte(i)
        local cw
        if b < 0x80 then
            local c = text:sub(i, i)
            cw = char_w[c]
            if not cw then
                cw = (c:lower() == c) and 11 or 14
            end
            i = i + 1
        elseif b < 0xE0 then
            cw = 12      -- Cyrillic, Greek, extended Latin
            i = i + 2
        elseif b < 0xF0 then
            cw = 25      -- CJK ideographs
            i = i + 3
        else
            cw = 25
            i = i + 4
        end
        w = w + cw
    end
    if w < 200 then w = 200 end
    if w > 880 then w = 880 end
    return w
end

-- One view per fight, reused while the words fit the same band width and
-- opened again when a longer or shorter line needs a different one. The band
-- art and the line sit in a stack, the art under the text; hiding the root
-- hides both, so the background never outlives the words. The combat clock
-- ticks 60 frames per active second and stands still during pauses and round
-- transitions, matching how the phrases themselves play.
local view = nil
local view_width = nil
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
    view_width = nil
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

    local line = sf2.text.read(entry.text)
    if not line or line == "" then
        return
    end

    local width = line_width(line)

    if not is_open() or view_width ~= width then
        if is_open() then
            sf2.ui.close(view)
        end
        view = sf2.ui.open {
            id = "vergil_subtitle",
            mount = "hud",
            placement = { anchor = "top", x = 0, y = 540 },
            root = {
                id = "band",
                kind = "stack",
                width = width,
                height = 56,
                children = {
                    { id = "art", kind = "image", width = width, height = 56, sprite = band },
                    { id = "line", kind = "text", width = width, height = 56,
                      text = line,
                      style = { font_size = 25, text_align = "center",
                                text_color = "#EBE1CD" } },
                },
            },
        }
        view_width = width
        if not logged_active then
            logged_active = true
            sf2.log.info("Vergil subtitles active")
        end
    else
        sf2.ui.update(view, "line", { text = line })
        sf2.ui.update(view, "band", { visible = true })
    end

    hide_at_frame = (frame or 0) + math.ceil(entry.hold * 60)
end

-- Called from the behavior's on_tick with the current combat frame.
local function on_tick(frame)
    if hide_at_frame and is_open() then
        if (frame or 0) >= hide_at_frame then
            sf2.ui.update(view, "band", { visible = false })
            hide_at_frame = nil
        end
    end
end

return {
    show = show,
    on_tick = on_tick,
    close = close,
}
