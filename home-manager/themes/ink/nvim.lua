-- Opaque Black Background (keeps Matugen fg & syntax colors)
local hl = vim.api.nvim_set_hl
for _, g in ipairs({
    "Normal", "NormalNC", "NormalFloat", "SignColumn",
    "SnacksNormal", "SnacksNormalNC", "SnacksWinBar", "SnacksWinBarNC",
    "SnacksBackdrop", "SnacksPicker", "SnacksPickerNormal", "SnacksPickerBorder",
    "SnacksPickerList", "SnacksPickerPreview", "SnacksPickerInput", "SnacksPickerBox", "SnacksPickerTree",
}) do
    local cur = vim.api.nvim_get_hl(0, { name = g, link = false })
    cur.bg = "#0a0a0a"
    hl(0, g, cur)
end
