extends Control

# -----------------------------------------------------------------------------
# MainMenu - Polished Indonesian indie simulator UI (Warung Life Simulator vibe)
# Built 100% programmatically in _ready() — zero .tscn editing required
# -----------------------------------------------------------------------------

# Audio / settings state (used by the SETTINGS pop-up).
var bgm_volume: float = 0.7
var sfx_volume: float = 0.8
var text_speed: int = 2
var fullscreen_mode: bool = false
var text_speed_names: Array = ["Lambat", "Normal", "Cepat"]


# Data leaderboard (contoh skor peserta UTBK — ditampilkan di pop-up LEADERBOARD).
var leaderboard_data: Array = [
	{"rank": 1, "name": "RAIHAN BINTANG", "score": 875, "major": "Teknik Informatika"},
	{"rank": 2, "name": "SITI RAHMAYANTI", "score": 820, "major": "Sistem Informasi"},
	{"rank": 3, "name": "DWI CAHYO WIBOWO", "score": 790, "major": "Ilmu Komputer"},
	{"rank": 4, "name": "PUTRI DEWI LESTARI", "score": 760, "major": "Teknik Elektro"},
	{"rank": 5, "name": "AGUS SALIM HIDAYAT", "score": 725, "major": "Statistika"},
]


# --- UI node references -------------------------------------------------------
var modal_backdrop: ColorRect
var popup_panel: PanelContainer
var popup_title: Label
var btn_tutup: Button
var popup_vbox: VBoxContainer
var content_vbox: VBoxContainer

# -----------------------------------------------------------------------------
# Lifecycle
# -----------------------------------------------------------------------------

func _ready() -> void:
	# Root fills the full 1280x720 screen — no cropping of the left side.
	set_anchors_preset(Control.PRESET_FULL_RECT)
	bgm_volume = AudioManager.get_bgm_volume()
	AudioManager.play_bgm("res://assets/audio/bgm/bgm_mainmenu.mp3")

	_build_background()
	_build_title_section()
	_build_button_section()
	_build_popup()
	_build_footer()

	# Modal starts completely hidden until a menu button is clicked.
	modal_backdrop.visible = false
	popup_panel.visible = false

# -----------------------------------------------------------------------------
# 1. Warm Nusantara background & daylight depth
# -----------------------------------------------------------------------------

func _build_background() -> void:
	# Base layer: warm golden-cream sunlit wall.
	var base = ColorRect.new()
	base.color = Color("#FDF6E3")
	base.size = Vector2(1280, 720)
	add_child(base)

	# Bottom terracotta / wood accent strip (height 120px at bottom).
	var wood_strip = ColorRect.new()
	wood_strip.color = Color("#D97736")
	wood_strip.size = Vector2(1280, 120)
	wood_strip.position = Vector2(0, 600)
	add_child(wood_strip)

	# Soft sunlight rays / accents in warm gold-amber (opacity 0.35).
	var ray_count: int = 4
	for i in range(ray_count):
		var ray = ColorRect.new()
		var c = Color("#FDE68A")
		c.a = 0.35
		ray.color = c
		ray.size = Vector2(200, 720)
		ray.position = Vector2(-100 + (i * 300), 0)
		ray.rotation = -0.15
		add_child(ray)

# -----------------------------------------------------------------------------
# 2. Hero title branding (left side)
# -----------------------------------------------------------------------------

func _build_title_section() -> void:
	# Small rounded pill badge above the title — Indonesian crimson-red.
	var badge = Button.new()
	badge.text = "EDISI SNBT • 100 HARI PERJUANGAN"
	badge.position = Vector2(70, 190)
	badge.size = Vector2(320, 34)
	badge.focus_mode = Control.FOCUS_NONE
	var badge_sb = StyleBoxFlat.new()
	badge_sb.bg_color = Color("#DC2626")
	badge_sb.corner_radius_top_left = 17
	badge_sb.corner_radius_top_right = 17
	badge_sb.corner_radius_bottom_left = 17
	badge_sb.corner_radius_bottom_right = 17
	badge.add_theme_stylebox_override("normal", badge_sb)
	badge.add_theme_font_size_override("font_size", 14)
	badge.add_theme_color_override("font_color", Color("#FFFFFF"))
	add_child(badge)

	# Title line 1: PEJUANG UTBK — deep wood-brown, no shadow.
	var title_utbk = Label.new()
	title_utbk.text = "PEJUANG UTBK"
	title_utbk.position = Vector2(70, 230)
	title_utbk.size = Vector2(640, 0)
	title_utbk.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_utbk.add_theme_font_size_override("font_size", 56)
	title_utbk.add_theme_color_override("font_color", Color("#3E2723"))
	add_child(title_utbk)

	# Title line 2: SIMULATOR — warm Nusantara gold-amber with white/cream outline.
	var title_sim = Label.new()
	title_sim.text = "SIMULATOR"
	title_sim.position = Vector2(70, 285)
	title_sim.size = Vector2(640, 0)
	title_sim.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_sim.add_theme_font_size_override("font_size", 56)
	title_sim.add_theme_color_override("font_color", Color("#D97706"))
	title_sim.add_theme_font_size_override("font_outline_size", 6)
	title_sim.add_theme_color_override("font_outline_color", Color("#FFFBEB"))
	add_child(title_sim)

	# Subtitle — warm brown.
	var subtitle = Label.new()
	subtitle.text = "Raih Kampus Impianmu Sebelum Waktu Habis"
	subtitle.position = Vector2(70, 350)
	subtitle.size = Vector2(640, 0)
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subtitle.add_theme_font_size_override("font_size", 20)
	subtitle.add_theme_color_override("font_color", Color("#5D4037"))
	add_child(subtitle)

# -----------------------------------------------------------------------------
# Footer version tag (bottom-left)
# -----------------------------------------------------------------------------

func _build_footer() -> void:
	var footer = Label.new()
	footer.text = "v0.1 Alpha"
	footer.position = Vector2(20, 690)
	footer.add_theme_font_size_override("font_size", 14)
	footer.add_theme_color_override("font_color", Color("#5D4037"))
	add_child(footer)

# -----------------------------------------------------------------------------
# Helper: style HSlider track/fill with Nusantara wood/gold palette
# -----------------------------------------------------------------------------

func _style_hslider(slider: HSlider, fill_color: Color) -> void:
	# Trough (track) — warm teak brown.
	var trough = StyleBoxFlat.new()
	trough.bg_color = Color("#92400E")
	trough.corner_radius_top_left = 6
	trough.corner_radius_top_right = 6
	trough.corner_radius_bottom_left = 6
	trough.corner_radius_bottom_right = 6
	slider.add_theme_stylebox_override("trough", trough)

	# Grab (handle) — Nusantara gold or emerald.
	var grab = StyleBoxFlat.new()
	grab.bg_color = fill_color
	grab.corner_radius_top_left = 8
	grab.corner_radius_top_right = 8
	grab.corner_radius_bottom_left = 8
	grab.corner_radius_bottom_right = 8
	slider.add_theme_stylebox_override("grab", grab)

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
		# PLAY — vibrant tropical emerald primary CTA with bottom shadow border.
		sb_normal = StyleBoxFlat.new()
		sb_normal.bg_color = Color("#16A34A")
		sb_normal.corner_radius_top_left = 14
		sb_normal.corner_radius_top_right = 14
		sb_normal.corner_radius_bottom_left = 14
		sb_normal.corner_radius_bottom_right = 14
		sb_normal.border_width_top = 0
		sb_normal.border_width_right = 0
		sb_normal.border_width_bottom = 4
		sb_normal.border_width_left = 0
		sb_normal.border_color = Color("#15803D")
		btn.add_theme_stylebox_override("normal", sb_normal)

		sb_hover = StyleBoxFlat.new()
		sb_hover.bg_color = Color("#22C55E")
		sb_hover.corner_radius_top_left = 14
		sb_hover.corner_radius_top_right = 14
		sb_hover.corner_radius_bottom_left = 14
		sb_hover.corner_radius_bottom_right = 14
		sb_hover.border_width_top = 0
		sb_hover.border_width_right = 0
		sb_hover.border_width_bottom = 4
		sb_hover.border_width_left = 0
		sb_hover.border_color = Color("#15803D")
		btn.add_theme_stylebox_override("hover", sb_hover)

		btn.add_theme_font_size_override("font_size", 20)
		btn.add_theme_color_override("font_color", Color("#FFFFFF"))
		btn.add_theme_color_override("font_color_hover", Color("#FFFFFF"))
	else:
		# Nusantara wooden / parchment cards for the other 3 buttons.
		sb_normal = StyleBoxFlat.new()
		sb_normal.bg_color = Color("#FFFBEB")
		sb_normal.corner_radius_top_left = 14
		sb_normal.corner_radius_top_right = 14
		sb_normal.corner_radius_bottom_left = 14
		sb_normal.corner_radius_bottom_right = 14
		sb_normal.border_width_top = 3
		sb_normal.border_width_right = 3
		sb_normal.border_width_bottom = 3
		sb_normal.border_width_left = 3
		sb_normal.border_color = Color("#B45309")
		btn.add_theme_stylebox_override("normal", sb_normal)

		sb_hover = StyleBoxFlat.new()
		sb_hover.bg_color = Color("#FEF3C7")
		sb_hover.corner_radius_top_left = 14
		sb_hover.corner_radius_top_right = 14
		sb_hover.corner_radius_bottom_left = 14
		sb_hover.corner_radius_bottom_right = 14
		sb_hover.border_width_top = 3
		sb_hover.border_width_right = 3
		sb_hover.border_width_bottom = 3
		sb_hover.border_width_left = 3
		sb_hover.border_color = Color("#B45309")
		btn.add_theme_stylebox_override("hover", sb_hover)

		btn.add_theme_font_size_override("font_size", 18)
		btn.add_theme_color_override("font_color", Color("#3E2723"))
		btn.add_theme_color_override("font_color_hover", Color("#3E2723"))

	# Hover: brighten modulate + tween border colors (no position/scale changes —
	# buttons stay 100% locked in their VBoxContainer slots).
	btn.mouse_entered.connect(func() -> void:
		var tween = create_tween()
		tween.tween_property(btn, "modulate", Color(1.1, 1.1, 1.1, 1.0), 0.15)
		tween.tween_property(sb_normal, "border_color", Color("#B45309"), 0.15)
		tween.tween_property(sb_hover, "border_color", Color("#B45309"), 0.15)
		tween.set_ease(Tween.EASE_OUT)
	)

	# Unhover: restore modulate + border colors.
	btn.mouse_exited.connect(func() -> void:
		var tween = create_tween()
		tween.tween_property(btn, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.15)
		tween.tween_property(sb_normal, "border_color", Color("#B45309"), 0.15)
		tween.tween_property(sb_hover, "border_color", Color("#B45309"), 0.15)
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

	# Full-screen warm amber backdrop.
	modal_backdrop = ColorRect.new()
	modal_backdrop.color = Color("#D97736")
	modal_backdrop.color.a = 0.45
	modal_backdrop.size = viewport_size
	modal_backdrop.visible = false
	modal_backdrop.mouse_filter = MOUSE_FILTER_STOP
	modal_backdrop.gui_input.connect(func(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.pressed:
			hide_popup()
	)
	add_child(modal_backdrop)

	# Centered modal panel: warm parchment, rounded 18px, 4px teak-wood border.
	popup_panel = PanelContainer.new()
	var sb_popup = StyleBoxFlat.new()
	sb_popup.bg_color = Color("#FFFBEB")
	sb_popup.corner_radius_top_left = 18
	sb_popup.corner_radius_top_right = 18
	sb_popup.corner_radius_bottom_left = 18
	sb_popup.corner_radius_bottom_right = 18
	sb_popup.border_width_top = 4
	sb_popup.border_width_right = 4
	sb_popup.border_width_bottom = 4
	sb_popup.border_width_left = 4
	sb_popup.border_color = Color("#92400E")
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
	popup_title.add_theme_color_override("font_color", Color("#3E2723"))
	# Let the title take available horizontal space so the X stays on the right.
	popup_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header_hbox.add_child(popup_title)

	var close_btn = Button.new()
	close_btn.text = "×"
	close_btn.custom_minimum_size = Vector2(32, 32)
	close_btn.focus_mode = Control.FOCUS_NONE
	close_btn.pressed.connect(hide_popup)
	var close_sb = StyleBoxFlat.new()
	close_sb.bg_color = Color("#DC2626")
	close_sb.corner_radius_top_left = 16
	close_sb.corner_radius_top_right = 16
	close_sb.corner_radius_bottom_left = 16
	close_sb.corner_radius_bottom_right = 16
	close_btn.add_theme_stylebox_override("normal", close_sb)
	close_btn.add_theme_font_size_override("font_size", 20)
	close_btn.add_theme_color_override("font_color", Color("#FFFFFF"))
	header_hbox.add_child(close_btn)
	popup_vbox.add_child(header_hbox)

	# --- Thin horizontal divider ---
	var divider = ColorRect.new()
	divider.color = Color("#B45309")
	divider.custom_minimum_size = Vector2(0, 2)
	popup_vbox.add_child(divider)

	# --- Scrollable content area ---
	var content_scroll = ScrollContainer.new()
	content_scroll.custom_minimum_size = Vector2(0, 250)
	content_scroll.focus_mode = Control.FOCUS_NONE

	content_vbox = VBoxContainer.new()
	content_vbox.add_theme_constant_override("separation", 18)
	content_scroll.add_child(content_vbox)
	popup_vbox.add_child(content_scroll)

	# --- Bottom TUTUP button (red/amber) ---
	btn_tutup = Button.new()
	btn_tutup.text = "TUTUP"
	btn_tutup.custom_minimum_size = Vector2(120, 40)
	btn_tutup.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	btn_tutup.pressed.connect(hide_popup)
	var tutup_sb = StyleBoxFlat.new()
	tutup_sb.bg_color = Color("#DC2626")
	tutup_sb.corner_radius_top_left = 10
	tutup_sb.corner_radius_top_right = 10
	tutup_sb.corner_radius_bottom_left = 10
	tutup_sb.corner_radius_bottom_right = 10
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
	# Column widths for perfect vertical alignment.
	var col_widths: Array = [95, 185, 115, 215]
	var col_alignments: Array = [HORIZONTAL_ALIGNMENT_CENTER, HORIZONTAL_ALIGNMENT_LEFT, HORIZONTAL_ALIGNMENT_CENTER, HORIZONTAL_ALIGNMENT_LEFT]

	# Header row: RankBadge | PlayerName | ScoreTag | ProdiLabel
	var header_row = HBoxContainer.new()
	header_row.add_theme_constant_override("separation", 0)

	var header_texts: Array = ["PERINGKAT", "NAMA PESERTA", "SKOR UTBK", "PRODI DITERIMA"]
	for i in range(4):
		var col = Label.new()
		col.text = header_texts[i]
		col.add_theme_font_size_override("font_size", 13)
		col.add_theme_color_override("font_color", Color("#5D4037"))
		col.custom_minimum_size = Vector2(col_widths[i], 0)
		col.horizontal_alignment = col_alignments[i]
		col.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		header_row.add_child(col)
	content_vbox.add_child(header_row)

	# Thin divider under the header row.
	var h_div = ColorRect.new()
	h_div.color = Color("#B45309")
	h_div.custom_minimum_size = Vector2(0, 1)
	content_vbox.add_child(h_div)

	# One HBoxContainer per leaderboard row — texts never overlap.
	for entry in leaderboard_data:
		var row = HBoxContainer.new()
		row.add_theme_constant_override("separation", 0)

		var col_data: Array = [
			str(entry["rank"]),
			entry["name"],
			str(entry["score"]),
			entry["major"],
		]
		var col_colors: Array = [Color("#D97706"), Color("#3E2723"), Color("#3E2723"), Color("#3E2723")]

		for i in range(4):
			var col_lbl = Label.new()
			col_lbl.text = col_data[i]
			col_lbl.add_theme_font_size_override("font_size", 16)
			col_lbl.add_theme_color_override("font_color", col_colors[i])
			col_lbl.custom_minimum_size = Vector2(col_widths[i], 0)
			col_lbl.horizontal_alignment = col_alignments[i]
			col_lbl.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			row.add_child(col_lbl)

		content_vbox.add_child(row)

func _popup_settings() -> void:
	# --- Row 1: BGM Volume ---
	_make_settings_row(
		"Volume Musik (BGM)", 0, 100, 1, bgm_volume * 100.0,
		Color("#D97706"), _on_bgm_changed
	)

	# --- Row 2: SFX Volume ---
	_make_settings_row("Volume Efek Suara (SFX)", 0, 100, 1, 90, Color("#D97706"), _on_sfx_changed)

	# --- Row 3: Text Speed ---
	var text_row = HBoxContainer.new()
	text_row.add_theme_constant_override("separation", 12)

	var lbl_ts = Label.new()
	lbl_ts.text = "Kecepatan Teks Cerita"
	lbl_ts.custom_minimum_size = Vector2(210, 0)
	lbl_ts.add_theme_font_size_override("font_size", 16)
	lbl_ts.add_theme_color_override("font_color", Color("#3E2723"))
	text_row.add_child(lbl_ts)

	var sld_ts = HSlider.new()
	sld_ts.min_value = 1
	sld_ts.max_value = 3
	sld_ts.step = 1
	sld_ts.value = float(text_speed)
	sld_ts.custom_minimum_size = Vector2(240, 24)
	_style_hslider(sld_ts, Color("#16A34A"))
	text_row.add_child(sld_ts)

	var lbl_ts_status = Label.new()
	lbl_ts_status.add_theme_font_size_override("font_size", 16)
	lbl_ts_status.add_theme_color_override("font_color", Color("#5D4037"))
	text_row.add_child(lbl_ts_status)

	sld_ts.value_changed.connect(_on_text_speed_changed.bind(lbl_ts_status))
	_on_text_speed_changed.call(float(text_speed), lbl_ts_status)

	content_vbox.add_child(text_row)

	# --- Row 4: Display Mode ---
	var disp_row = HBoxContainer.new()
	disp_row.add_theme_constant_override("separation", 12)

	var lbl_disp = Label.new()
	lbl_disp.text = "Mode Layar"
	lbl_disp.custom_minimum_size = Vector2(210, 0)
	lbl_disp.add_theme_font_size_override("font_size", 16)
	lbl_disp.add_theme_color_override("font_color", Color("#3E2723"))
	disp_row.add_child(lbl_disp)

	var chk_fullscreen = CheckButton.new()
	chk_fullscreen.text = "Fullscreen"
	chk_fullscreen.button_pressed = fullscreen_mode
	chk_fullscreen.add_theme_font_size_override("font_size", 16)
	chk_fullscreen.add_theme_color_override("font_color", Color("#3E2723"))
	disp_row.add_child(chk_fullscreen)

	chk_fullscreen.toggled.connect(_on_fullscreen_toggled)

	content_vbox.add_child(disp_row)

	# --- Row 5: Reset Data Leaderboard ---
	var reset_row = HBoxContainer.new()
	reset_row.add_theme_constant_override("separation", 12)

	var lbl_reset = Label.new()
	lbl_reset.text = "Reset Data"
	lbl_reset.custom_minimum_size = Vector2(210, 0)
	lbl_reset.add_theme_font_size_override("font_size", 16)
	lbl_reset.add_theme_color_override("font_color", Color("#3E2723"))
	reset_row.add_child(lbl_reset)

	var btn_reset = Button.new()
	btn_reset.text = "Reset Data Leaderboard"
	btn_reset.custom_minimum_size = Vector2(240, 40)
	var reset_sb = StyleBoxFlat.new()
	reset_sb.bg_color = Color("#DC2626")
	reset_sb.corner_radius_top_left = 10
	reset_sb.corner_radius_top_right = 10
	reset_sb.corner_radius_bottom_left = 10
	reset_sb.corner_radius_bottom_right = 10
	btn_reset.add_theme_stylebox_override("normal", reset_sb)
	btn_reset.add_theme_font_size_override("font_size", 16)
	btn_reset.add_theme_color_override("font_color", Color("#FFFFFF"))
	reset_row.add_child(btn_reset)

	var lbl_reset_confirm = Label.new()
	lbl_reset_confirm.add_theme_font_size_override("font_size", 16)
	lbl_reset_confirm.add_theme_color_override("font_color", Color("#16A34A"))
	lbl_reset_confirm.visible = false
	reset_row.add_child(lbl_reset_confirm)

	btn_reset.pressed.connect(_on_reset_pressed.bind(chk_fullscreen, lbl_reset_confirm))

	content_vbox.add_child(reset_row)


func _make_settings_row(label_text: String, min_val: float, max_val: float, step_val: float, start_val: float, fill_color: Color, value_label_func: Callable) -> void:
	var row = HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)

	var lbl = Label.new()
	lbl.text = label_text
	lbl.custom_minimum_size = Vector2(210, 0)
	lbl.add_theme_font_size_override("font_size", 16)
	lbl.add_theme_color_override("font_color", Color("#3E2723"))
	row.add_child(lbl)

	var sld = HSlider.new()
	sld.min_value = min_val
	sld.max_value = max_val
	sld.step = step_val
	sld.value = start_val
	sld.custom_minimum_size = Vector2(240, 24)
	_style_hslider(sld, fill_color)
	row.add_child(sld)

	var val_lbl = Label.new()
	val_lbl.add_theme_font_size_override("font_size", 16)
	val_lbl.add_theme_color_override("font_color", Color("#5D4037"))
	row.add_child(val_lbl)

	sld.value_changed.connect(value_label_func.bind(val_lbl))
	value_label_func.call(start_val, val_lbl)

	content_vbox.add_child(row)


func _on_bgm_changed(val: float, lbl: Label) -> void:
	var pct = int(val)
	lbl.text = str(pct) + "%"
	bgm_volume = val / 100.0
	AudioManager.set_bgm_volume(bgm_volume)


func _on_sfx_changed(val: float, lbl: Label) -> void:
	var pct = int(val)
	lbl.text = str(pct) + "%"
	sfx_volume = val / 100.0
	print("Volume SFX: ", pct, "%")


func _on_text_speed_changed(val: float, lbl: Label) -> void:
	text_speed = int(val)
	lbl.text = text_speed_names[text_speed - 1]


func _on_fullscreen_toggled(pressed: bool) -> void:
	fullscreen_mode = pressed
	if pressed:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	print("Fullscreen: ", pressed)


func _on_reset_pressed(chk: CheckButton, lbl: Label) -> void:
	bgm_volume = 0.7
	AudioManager.set_bgm_volume(bgm_volume)
	sfx_volume = 0.8
	text_speed = 2
	fullscreen_mode = false
	chk.set_pressed(false)
	lbl.text = "Data berhasil di-reset!"
	lbl.visible = true
	print("Data pengaturan direset ke default.")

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
		lbl.add_theme_color_override("font_color", Color("#3E2723"))
		if line == "PEJUANG UTBK SIMULATOR":
			lbl.add_theme_color_override("font_color", Color("#D97706"))
			lbl.add_theme_font_size_override("font_size", 22)
		content_vbox.add_child(lbl)

# -----------------------------------------------------------------------------
# Button actions
# -----------------------------------------------------------------------------

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://setup_screen.tscn")

func _on_leaderboard_pressed() -> void:
	show_popup("leaderboard")

func _on_settings_pressed() -> void:
	show_popup("settings")

func _on_credits_pressed() -> void:
	show_popup("credits")

func _on_reset_data_pressed() -> void:
	bgm_volume = 0.7
	AudioManager.set_bgm_volume(bgm_volume)
	sfx_volume = 0.8
	print("Data pengaturan direset ke default.")
