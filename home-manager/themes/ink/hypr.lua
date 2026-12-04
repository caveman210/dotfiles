-- Ink Opaque Override
hl.config({
	decoration = {
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		blur = { enabled = false },
	},
})
hl.window_rule({ name = "opaque-all", match = { class = ".*" }, opacity = 1.0 })
hl.window_rule({ name = "zathura", match = { class = "^(org\\.pwmt\\.zathura|[Zz]athura)$" }, opacity = 1.0 })
hl.window_rule({ name = "zen-beta", match = { class = "^(zen-beta)$" }, opacity = 1.0 })
hl.window_rule({ name = "obsidian", match = { class = "md.obsidian.Obsidian" }, opacity = 1.0 })
hl.window_rule({ name = "codex-desktop", match = { class = "(?i)^codex-desktop$" }, opacity = 1.0 })
hl.window_rule({ name = "lm-studio", match = { class = "(?i)^(lm studio|lm-studio)$" }, opacity = 1.0 })
hl.window_rule({ name = "zapfast", match = { class = "(?i)^(zapfast|ZapFast)" }, opacity = 1.0 })
