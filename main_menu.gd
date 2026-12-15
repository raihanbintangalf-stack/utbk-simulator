extends Control

# -----------------------------------------------------------------------------
# MainMenu - Polished Indonesian indie simulator UI (Warung Life Simulator vibe)
# Built 100% programmatically in _ready() — zero .tscn editing required
# -----------------------------------------------------------------------------

# Audio / settings state (used by the SETTINGS pop-up).
var bgm_volume: float = 0.7
var sfx_volume: float = 0.8

# Dummy Hall of Fame data for the LEADERBOARD pop-up.
var leaderboard_data: Array = [
	{"rank": 1, "name": "Andi Saputra", "score": 850, "major": "Teknik Informatika"},
	{"rank": 2, "name": "Budi Wijaya", "score": 790, "major": "Sistem Informasi"},
	{"rank": 3, "name": "Citra Lestari", "score": 760, "major": "Manajemen Bisnis"},
	{"rank": 4, "name": "Dedi Kurniawan", "score": 720, "major": "Akuntansi"},
	{"rank": 5, "name": "Eka Putri", "score": 690, "major": "Ekonomi"},
]

# --- UI node references -------------------------------------------------------
var modal_backdrop: ColorRect
var popup_panel: PanelContainer
var popup_title: Label
var btn_tutup: Button
var popup_vbox: VBoxContainer
var content_vbox: VBoxContainer

# --- Button tween state -------------------------------------------------------
# (No position tweening needed — buttons stay locked in VBoxContainer slots.)

# -----------------------------------------------------------------------------
# Lifecycle
# -----------------------------------------------------------------------------

func _ready() -> void:
	# Root fills the full 1280x720 screen — no cropping of the left side.
	set_anchors_preset(Control.PRESET_FULL_RECT)

	_build_background()
	_build_title_section()
	_build_button_section()
	_build_popup()
	_build_footer()

	# Modal starts completely hidden until a menu button is clicked.
	modal_backdrop.visible = false
	popup_panel.visible = false

# -----------------------------------------------------------------------------
# 1. Atmospheric layered background & depth
# -----------------------------------------------------------------------------

func _build_background() -> void:
	# Base layer: warm dusk / twilight.
	var base = ColorRect.new()
	base.color = Color("#1B1528")
	base.size = Vector2(1280, 720)
	add_child(base)

	# Subtle diagonal ambient accent strips (warm gold, very faint).
	var strip_count: int = 5
	for i in range(strip_count):
		var strip = ColorRect.new()
		var c = Color("#FFD166")
		c.a = 0.035
		strip.color = c
		strip.size = Vector2(140, 860)
		strip.position = Vector2(-70 + (i * 250), -80)
		strip.rotation = -0.22
		add_child(strip)

	# Vignette overlay: darkened corners so foreground UI pops.
	var vignette_size: Vector2 = Vector2(460, 460)
	var corner_positions: Array = [
		Vector2(0, 0),
		Vector2(1280 - vignette_size.x, 0),
		Vector2(0, 720 - vignette_size.y),
		Vector2(1280 - vignette_size.x, 720 - vignette_size.y),
	]
	for pos in corner_positions:
		var vignette = ColorRect.new()
		vignette.color = Color(0, 0, 0, 0.55)
		vignette.size = vignette_size
		vignette.position = pos
		add_child(vignette)

# -----------------------------------------------------------------------------
# 2. Hero title branding (left side)
# -----------------------------------------------------------------------------

func _build_title_section() -> void:
	# Small rounded pill badge above the title.
	var badge = Button.new()
	badge.text = "EDISI SNBT • 100 HARI PERJUANGAN"
	badge.position = Vector2(70, 190)
	badge.size = Vector2(320, 34)
	badge.focus_mode = Control.FOCUS_NONE
	var badge_sb = StyleBoxFlat.new()
	badge_sb.bg_color = Color("#FFD166")
	badge_sb.corner_radius_top_left = 17
	badge_sb.corner_radius_top_right = 17
	badge_sb.corner_radius_bottom_left = 17
	badge_sb.corner_radius_bottom_right = 17
	badge.add_theme_stylebox_override("normal", badge_sb)
	badge.add_theme_font_size_override("font_size", 14)
	badge.add_theme_color_override("font_color", Color("#1B1528"))
	add_child(badge)

	# Title line 1: PEJUANG UTBK — pure white with drop shadow.
	var title_utbk = Label.new()
	title_utbk.text = "PEJUANG UTBK"
	title_utbk.position = Vector2(70, 230)
	title_utbk.size = Vector2(640, 0)
	title_utbk.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_utbk.add_theme_font_size_override("font_size", 56)
	title_utbk.add_theme_color_override("font_color", Color("#FFFFFF"))
	title_utbk.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.55))
	add_child(title_utbk)

	# Title line 2: SIMULATOR — warm gold with drop shadow.
	var title_sim = Label.new()
	title_sim.text = "SIMULATOR"
	title_sim.position = Vector2(70, 285)
	title_sim.size = Vector2(640, 0)
	title_sim.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_sim.add_theme_font_size_override("font_size", 56)
	title_sim.add_theme_color_override("font_color", Color("#FFD166"))
	title_sim.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.55))
	add_child(title_sim)

	# Subtitle — soft gray.
	var subtitle = Label.new()
	subtitle.text = "Raih Kampus Impianmu Sebelum Waktu Habis"
	subtitle.position = Vector2(70, 350)
	subtitle.size = Vector2(640, 0)
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subtitle.add_theme_font_size_override("font_size", 20)
	subtitle.add_theme_color_override("font_color", Color("#CBD5E1"))
	add_child(subtitle)

# -----------------------------------------------------------------------------
# Footer version tag (bottom-left)
# -----------------------------------------------------------------------------

func _build_footer() -> void:
	var footer = Label.new()
	footer.text = "v0.1 Alpha • Built with Godot 4"
	footer.position = Vector2(20, 690)
	footer.add_theme_font_size_override("font_size", 14)
	footer.add_theme_color_override("font_color", Color("#64748B"))
	add_child(footer)

# -----------------------------------------------------------------------------
# 3. Tactile game buttons with tween micro-interactions (right side)
# -----------------------------------------------------------------------------

func _build_button_section() -> void:
	var container = VBoxContainer.new()
	container.position = Vector2(820, 180)
	container.size = Vector2(380, 0)
	container.add_theme_constant_override("separation", 16)

	var button_texts: Array = ["PLAY", "LEADERBOARD", "SETTINGS", "CREDITS"]
	var button_actions: Array = [
		_on_play_pressed,
		_on_leaderboard_pressed,
		_on_settings_pressed,
		_on_credits_pressed,
	]

	for i in button_texts.size():
		var is_primary: bool = (button_texts[i] == "PLAY")
		var btn = _create_menu_button(button_texts[i], is_primary)
		btn.pressed.connect(button_actions[i])
		container.add_child(btn)

	add_child(container)

func _create_menu_button(label_text: String, is_primary: bool) -> Button:
	var btn = Button.new()
	btn.text = label_text
	btn.custom_minimum_size = Vector2(380, 64)
	btn.focus_mode = Control.FOCUS_NONE

	# Declared outside if/else so signal closures can capture them.
	var sb_normal: StyleBoxFlat
	var sb_hover: StyleBoxFlat

	if is_primary:
		# PLAY — vibrant emerald primary CTA.
		sb_normal = StyleBoxFlat.new()
		sb_normal.bg_color = Color("#10B981")
		sb_normal.corner_radius_top_left = 14
		sb_normal.corner_radius_top_right = 14
		sb_normal.corner_radius_bottom_left = 14
		sb_normal.corner_radius_bottom_right = 14
		btn.add_theme_stylebox_override("normal", sb_normal)

		sb_hover = StyleBoxFlat.new()
		sb_hover.bg_color = Color("#34D399")
		sb_hover.corner_radius_top_left = 14
		sb_hover.corner_radius_top_right = 14
		sb_hover.corner_radius_bottom_left = 14
		sb_hover.corner_radius_bottom_right = 14
		btn.add_theme_stylebox_override("hover", sb_hover)

		btn.add_theme_font_size_override("font_size", 20)
		btn.add_theme_color_override("font_color", Color("#1B1528"))
		btn.add_theme_color_override("font_color_hover", Color("#1B1528"))
	else:
		# Glassmorphic dark cards for the other 3 buttons.
		sb_normal = StyleBoxFlat.new()
		sb_normal.bg_color = Color(0.12, 0.14, 0.22, 0.9)
		sb_normal.corner_radius_top_left = 14
		sb_normal.corner_radius_top_right = 14
		sb_normal.corner_radius_bottom_left = 14
		sb_normal.corner_radius_bottom_right = 14
		sb_normal.border_width_top = 2
		sb_normal.border_width_right = 2
		sb_normal.border_width_bottom = 2
		sb_normal.border_width_left = 2
		sb_normal.border_color = Color("#334155")
		btn.add_theme_stylebox_override("normal", sb_normal)

		sb_hover = StyleBoxFlat.new()
		sb_hover.bg_color = Color(0.12, 0.14, 0.22, 0.9)
		sb_hover.corner_radius_top_left = 14
		sb_hover.corner_radius_top_right = 14
		sb_hover.corner_radius_bottom_left = 14
		sb_hover.corner_radius_bottom_right = 14
		sb_hover.border_width_top = 2
		sb_hover.border_width_right = 2
		sb_hover.border_width_bottom = 2
		sb_hover.border_width_left = 2
		sb_hover.border_color = Color("#FFD166")
		btn.add_theme_stylebox_override("hover", sb_hover)

		btn.add_theme_font_size_override("font_size", 18)
		btn.add_theme_color_override("font_color", Color("#FFFFFF"))
		btn.add_theme_color_override("font_color_hover", Color("#FFD166"))

	# Hover: brighten modulate + tween border colors (no position/scale changes —
	# buttons stay 100% locked in their VBoxContainer slots).
	btn.mouse_entered.connect(func() -> void:
		var tween = create_tween()
		tween.tween_property(btn, "modulate", Color(1.12, 1.12, 1.12, 1.0), 0.15)
		tween.tween_property(sb_normal, "border_color", Color("#FFD166"), 0.15)
		tween.tween_property(sb_hover, "border_color", Color("#FFD166"), 0.15)
		tween.set_ease(Tween.EASE_OUT)
	)

	# Unhover: restore modulate + border colors.
	btn.mouse_exited.connect(func() -> void:
		var tween = create_tween()
		tween.tween_property(btn, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.15)
		tween.tween_property(sb_normal, "border_color", Color("#334155"), 0.15)
		tween.tween_property(sb_hover, "border_color", Color("#FFD166"), 0.15)
		tween.set_ease(Tween.EASE_OUT)
	)

	# Click: subtle squish on scale only (position untouched — stays in VBox slot).
	btn.pressed.connect(func() -> void:
		var tween = create_tween()
		tween.tween_property(btn, "scale", Vector2(0.97, 0.97), 0.06)
		tween.set_ease(Tween.EASE_OUT)
		tween.tween_callback(func() -> void:
			btn.scale = Vector2(1.0, 1.0)
		)
	)

	# Verify click signal wiring by logging which button fired.
	btn.pressed.connect(func() -> void:
		print("Menu button pressed: ", label_text)
	)

	return btn

# -----------------------------------------------------------------------------
# 4. Polished modal pop-up with dimmed backdrop (hidden on start)
# -----------------------------------------------------------------------------

func _build_popup() -> void:
	var viewport_size: Vector2 = get_viewport_rect().size
	var popup_size: Vector2 = Vector2(680, 460)

	# Full-screen dimmed backdrop.
	modal_backdrop = ColorRect.new()
	modal_backdrop.color = Color(0, 0, 0, 0.72)
	modal_backdrop.size = viewport_size
	modal_backdrop.visible = false
	modal_backdrop.mouse_filter = MOUSE_FILTER_STOP
	modal_backdrop.gui_input.connect(func(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.pressed:
			hide_popup()
	)
	add_child(modal_backdrop)

	# Centered modal panel: dark slate, rounded 18px, 2px gold border.
	popup_panel = PanelContainer.new()
	var sb_popup = StyleBoxFlat.new()
	sb_popup.bg_color = Color("#1E293B")
	sb_popup.corner_radius_top_left = 18
	sb_popup.corner_radius_top_right = 18
	sb_popup.corner_radius_bottom_left = 18
	sb_popup.corner_radius_bottom_right = 18
	sb_popup.border_width_top = 2
	sb_popup.border_width_right = 2
	sb_popup.border_width_bottom = 2
	sb_popup.border_width_left = 2
	sb_popup.border_color = Color("#FFD166")
	popup_panel.add_theme_stylebox_override("panel", sb_popup)
	popup_panel.size = popup_size
	popup_panel.position = (viewport_size - popup_size) / 2
	popup_panel.scale = Vector2(0.85, 0.85)  # start scaled down for the open tween
	popup_panel.visible = false
	add_child(popup_panel)

	# MarginContainer: 28px padding on all sides.
	var popup_margin = MarginContainer.new()
	popup_margin.add_theme_constant_override("margin_left", 28)
	popup_margin.add_theme_constant_override("margin_top", 28)
	popup_margin.add_theme_constant_override("margin_right", 28)
	popup_margin.add_theme_constant_override("margin_bottom", 28)
	popup_panel.add_child(popup_margin)

	# Single VBoxContainer: separation = 16.
	popup_vbox = VBoxContainer.new()
	popup_vbox.add_theme_constant_override("separation", 16)
	popup_margin.add_child(popup_vbox)

	# --- Header bar: title on left, X close button on right ---
	var header_hbox = HBoxContainer.new()
	header_hbox.add_theme_constant_override("separation", 12)

	popup_title = Label.new()
	popup_title.add_theme_font_size_override("font_size", 22)
	popup_title.add_theme_color_override("font_color", Color("#FFD166"))
	# Let the title take available horizontal space so the X stays on the right.
	popup_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header_hbox.add_child(popup_title)

	var close_btn = Button.new()
	close_btn.text = "×"
	close_btn.custom_minimum_size = Vector2(32, 32)
	close_btn.focus_mode = Control.FOCUS_NONE
	close_btn.pressed.connect(hide_popup)
	var close_sb = StyleBoxFlat.new()
	close_sb.bg_color = Color(0, 0, 0, 0)
	close_sb.corner_radius_top_left = 16
	close_sb.corner_radius_top_right = 16
	close_sb.corner_radius_bottom_left = 16
	close_sb.corner_radius_bottom_right = 16
	close_btn.add_theme_stylebox_override("normal", close_sb)
	close_btn.add_theme_font_size_override("font_size", 20)
	close_btn.add_theme_color_override("font_color", Color("#CBD5E1"))
	header_hbox.add_child(close_btn)
	popup_vbox.add_child(header_hbox)

	# --- Thin horizontal divider ---
	var divider = ColorRect.new()
	divider.color = Color("#334155")
	divider.custom_minimum_size = Vector2(0, 2)
	popup_vbox.add_child(divider)

	# --- Scrollable content area ---
	var content_scroll = ScrollContainer.new()
	content_scroll.custom_minimum_size = Vector2(0, 250)
	content_scroll.focus_mode = Control.FOCUS_NONE

	content_vbox = VBoxContainer.new()
	content_vbox.add_theme_constant_override("separation", 12)
	content_scroll.add_child(content_vbox)
	popup_vbox.add_child(content_scroll)

	# --- Bottom TUTUP button ---
	btn_tutup = Button.new()
	btn_tutup.text = "TUTUP"
	btn_tutup.custom_minimum_size = Vector2(120, 40)
	btn_tutup.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	btn_tutup.pressed.connect(hide_popup)
	var tutup_sb = StyleBoxFlat.new()
	tutup_sb.bg_color = Color(0.12, 0.14, 0.22, 0.9)
	tutup_sb.corner_radius_top_left = 10
	tutup_sb.corner_radius_top_right = 10
	tutup_sb.corner_radius_bottom_left = 10
	tutup_sb.corner_radius_bottom_right = 10
	tutup_sb.border_width_top = 1
	tutup_sb.border_width_right = 1
	tutup_sb.border_width_bottom = 1
	tutup_sb.border_width_left = 1
	tutup_sb.border_color = Color("#334155")
	btn_tutup.add_theme_stylebox_override("normal", tutup_sb)
	btn_tutup.add_theme_font_size_override("font_size", 16)
	btn_tutup.add_theme_color_override("font_color", Color("#FFFFFF"))
	popup_vbox.add_child(btn_tutup)

func show_popup(mode: String) -> void:
	modal_backdrop.visible = true
	popup_panel.visible = true
	popup_panel.scale = Vector2(0.85, 0.85)  # reset for repeatable scale-in
	popup_title.text = mode.to_upper()

	# Clear only the scrollable content area (keep header, divider, TUTUP).
	for child in content_vbox.get_children():
		child.queue_free()

	match mode:
		"leaderboard":
			_popup_leaderboard()
		"settings":
			_popup_settings()
		"credits":
			_popup_credits()

	# Animate opening: smooth scale-in from 0.85 to 1.0.
	var tween = create_tween()
	tween.tween_property(popup_panel, "scale", Vector2(1.0, 1.0), 0.22)
	tween.set_ease(Tween.EASE_OUT)

func hide_popup() -> void:
	popup_panel.visible = false
	modal_backdrop.visible = false

# -----------------------------------------------------------------------------
# Pop-up contents (structured HBoxContainer columns — zero overlapping text)
# -----------------------------------------------------------------------------

func _popup_leaderboard() -> void:
	# Header row: RankBadge | PlayerName | ScoreTag | ProdiLabel
	var header_row = HBoxContainer.new()
	header_row.add_theme_constant_override("separation", 20)

	var rank_col = Label.new()
	rank_col.text = "PERINGKAT"
	rank_col.add_theme_font_size_override("font_size", 13)
	rank_col.add_theme_color_override("font_color", Color("#94A3B8"))
	header_row.add_child(rank_col)

	var name_col = Label.new()
	name_col.text = "NAMA PESERTA"
	name_col.add_theme_font_size_override("font_size", 13)
	name_col.add_theme_color_override("font_color", Color("#94A3B8"))
	header_row.add_child(name_col)

	var score_col = Label.new()
	score_col.text = "SKOR UTBK"
	score_col.add_theme_font_size_override("font_size", 13)
	score_col.add_theme_color_override("font_color", Color("#94A3B8"))
	header_row.add_child(score_col)

	var major_col = Label.new()
	major_col.text = "PRODI DITERIMA"
	major_col.add_theme_font_size_override("font_size", 13)
	major_col.add_theme_color_override("font_color", Color("#94A3B8"))
	header_row.add_child(major_col)
	content_vbox.add_child(header_row)

	# Thin divider under the header row.
	var h_div = ColorRect.new()
	h_div.color = Color("#334155")
	h_div.custom_minimum_size = Vector2(0, 1)
	content_vbox.add_child(h_div)

	# One HBoxContainer per leaderboard row — texts never overlap.
	for entry in leaderboard_data:
		var row = HBoxContainer.new()
		row.add_theme_constant_override("separation", 20)

		var rank_lbl = Label.new()
		rank_lbl.text = str(entry["rank"])
		rank_lbl.add_theme_font_size_override("font_size", 16)
		rank_lbl.add_theme_color_override("font_color", Color("#FFD166"))
		row.add_child(rank_lbl)

		var name_lbl = Label.new()
		name_lbl.text = entry["name"]
		name_lbl.add_theme_font_size_override("font_size", 16)
		name_lbl.add_theme_color_override("font_color", Color("#FFFFFF"))
		row.add_child(name_lbl)

		var score_lbl = Label.new()
		score_lbl.text = str(entry["score"])
		score_lbl.add_theme_font_size_override("font_size", 16)
		score_lbl.add_theme_color_override("font_color", Color("#FFFFFF"))
		row.add_child(score_lbl)

		var major_lbl = Label.new()
		major_lbl.text = entry["major"]
		major_lbl.add_theme_font_size_override("font_size", 16)
		major_lbl.add_theme_color_override("font_color", Color("#FFFFFF"))
		row.add_child(major_lbl)

		content_vbox.add_child(row)

func _popup_settings() -> void:
	# --- BGM volume ---
	var lbl_bgm = Label.new()
	lbl_bgm.text = "Volume BGM"
	lbl_bgm.add_theme_font_size_override("font_size", 17)
	lbl_bgm.add_theme_color_override("font_color", Color("#FFFFFF"))
	content_vbox.add_child(lbl_bgm)

	var sld_bgm = HSlider.new()
	sld_bgm.custom_minimum_size = Vector2(0, 24)
	sld_bgm.min = 0
	sld_bgm.max = 100
	sld_bgm.value = bgm_volume * 100
	sld_bgm.value_changed.connect(func(val: float) -> void:
		bgm_volume = val / 100.0
		print("Volume BGM: %d" % int(bgm_volume * 100))
	)
	content_vbox.add_child(sld_bgm)

	# --- SFX volume ---
	var lbl_sfx = Label.new()
	lbl_sfx.text = "Volume SFX"
	lbl_sfx.add_theme_font_size_override("font_size", 17)
	lbl_sfx.add_theme_color_override("font_color", Color("#FFFFFF"))
	content_vbox.add_child(lbl_sfx)

	var sld_sfx = HSlider.new()
	sld_sfx.custom_minimum_size = Vector2(0, 24)
	sld_sfx.min = 0
	sld_sfx.max = 100
	sld_sfx.value = sfx_volume * 100
	sld_sfx.value_changed.connect(func(val: float) -> void:
		sfx_volume = val / 100.0
		print("Volume SFX: %d" % int(sfx_volume * 100))
	)
	content_vbox.add_child(sld_sfx)

	# --- Reset Data button ---
	var btn_reset = Button.new()
	btn_reset.text = "Reset Data"
	btn_reset.custom_minimum_size = Vector2(160, 38)
	btn_reset.horizontal_size_flags = Control.SIZE_SHRINK_CENTER
	btn_reset.pressed.connect(_on_reset_data_pressed)
	content_vbox.add_child(btn_reset)

func _popup_credits() -> void:
	var lines: Array = [
		"PEJUANG UTBK SIMULATOR",
		"",
		"Dibuat oleh: Solo Developer",
		"Perancang, Programmer, & Suara: Satu Orang",
		"",
		"Inspirasi: Warung Life Simulator",
		"",
		"Terima kasih telah bermain!",
		"Semangat belajar UTBK!",
	]
	for line in lines:
		var lbl = Label.new()
		lbl.text = line
		lbl.add_theme_font_size_override("font_size", 18)
		lbl.add_theme_color_override("font_color", Color("#FFFFFF"))
		if line == "PEJUANG UTBK SIMULATOR":
			lbl.add_theme_color_override("font_color", Color("#FFD166"))
			lbl.add_theme_font_size_override("font_size", 22)
		content_vbox.add_child(lbl)

# -----------------------------------------------------------------------------
# Button actions
# -----------------------------------------------------------------------------

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")

func _on_leaderboard_pressed() -> void:
	show_popup("leaderboard")

func _on_settings_pressed() -> void:
	show_popup("settings")

func _on_credits_pressed() -> void:
	show_popup("credits")

func _on_reset_data_pressed() -> void:
	bgm_volume = 0.7
	sfx_volume = 0.8
	print("Data pengaturan direset ke default.")
