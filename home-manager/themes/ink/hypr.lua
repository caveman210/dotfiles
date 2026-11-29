-- Ink Opaque Override
hl.config({
	decoration = {
		blur = { enabled = false },
	},
})
hl.window_rule({ name = "zathura", match = { class = "^(org\\.pwmt\\.zathura|[Zz]athura)$" }, opacity = 1.0 })
hl.window_rule({ name = "zen-beta", match = { class = "^(zen-beta)$" }, opacity = 1.0 })
hl.window_rule({ name = "obsidian", match = { class = "md.obsidian.Obsidian" }, opacity = 1.0 })
