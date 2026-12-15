extends Control

const UTBK_NEWS: Array[String] = [
	"BREAKING: Pendaftar SNBT tembus 800 ribu peserta! Persaingan semakin ketat!",
	"TIPS: Penalaran Matematika sering jadi batu sandungan, perbanyak latihan soal cerita!",
	"INFO: Kemendikbud ingatkan peserta membawa kartu ujian resmi ke pusat UTBK!",
	"BIMBEL NEWS: Metode 'Sistem Kebut Semalam' terbukti meningkatkan risiko burnout!",
	"RUMOR: Passing Grade prodi rumpun kesehatan dan teknik diprediksi bersaing ketat!",
	"INFO: Tryout Akbar Nasional berikutnya segera dibuka! Siapkan stamina dan fokus!",
	"TIPS: Jangan lupakan Literasi Bahasa Inggris, sering banyak teks jebakan!",
]

const STUDENT_NEWS: Array[String] = [
	"KOCAK: Siswa tertidur saat TO, mimpi sudah lulus di Harvard padahal baru jawab 2 soal.",
	"KULINER: Penjual bubur depan bimbel laris manis akibat siswa stres butuh asupan karbo.",
	"HEBOH: Peserta gap-year panik lupa password akun SNBT, ternyata cuma caps lock menyala.",
	"MITOS: Belajar sambil dengerin musik lo-fi diklaim bikin ngantuk ketimbang paham materi.",
	"FAKTA: Menatap tumpukan buku Wangsit selama 1 jam tidak otomatis memindahkan ilmu ke otak.",
	"WARGA: Kucing peliharaan tertidur di atas buku TPS, pemilik sebut sebagai 'dukungan moral'.",
]

var day_label: Label
var identity_label: Label
var target_label: Label
var stamina_value_label: Label
var stamina_bar: ProgressBar
var focus_value_label: Label
var focus_bar: ProgressBar
var stress_value_label: Label
var stress_bar: ProgressBar
var money_label: Label
var score_label: Label
var target_badge: Label
var calendar_day_label: Label
var narrative_label: Label
var news_label: Label
var news_clip_container: Control
var action_buttons: Array[Button] = []
var modal_overlay: Control
var _game_over: bool = false
var _marquee_needs_reset: bool = false


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	size = Vector2(1280, 720)
	randomize()
	_build_ui()
	_update_ui()
	_set_narrative("Meja belajar sudah siap. Pilih kegiatan hari ini dan jaga fokusmu!")


func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#FDF6E3")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var layout := VBoxContainer.new()
	layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layout.add_theme_constant_override("separation", 0)
	add_child(layout)
	layout.add_child(_build_hud())

	var stage := Control.new()
	stage.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	stage.custom_minimum_size.y = 500
	layout.add_child(stage)
	_build_study_room(stage)
	layout.add_child(_build_news_ticker())


func _build_hud() -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 125)
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FDF6E3"), Color("#92400E"), 2, 0, 12)
	)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	panel.add_child(row)

	var profile := VBoxContainer.new()
	profile.custom_minimum_size.x = 470
	profile.size_flags_horizontal = Control.SIZE_FILL
	profile.add_theme_constant_override("separation", 4)
	row.add_child(profile)

	var title := Label.new()
	title.text = "PEJUANG UTBK SIMULATOR"
	title.add_theme_font_size_override("font_size", 23)
	title.add_theme_color_override("font_color", Color("#3E2723"))
	profile.add_child(title)

	var identity_row := HBoxContainer.new()
	identity_row.add_theme_constant_override("separation", 9)
	profile.add_child(identity_row)

	var day_badge := PanelContainer.new()
	day_badge.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#D97736"), Color("#92400E"), 1, 7, 7)
	)
	identity_row.add_child(day_badge)
	day_label = Label.new()
	day_label.add_theme_font_size_override("font_size", 14)
	day_label.add_theme_color_override("font_color", Color("#FFFBEB"))
	day_badge.add_child(day_label)

	identity_label = Label.new()
	identity_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	identity_label.clip_text = true
	identity_label.add_theme_font_size_override("font_size", 14)
	identity_label.add_theme_color_override("font_color", Color("#3E2723"))
	identity_row.add_child(identity_label)

	target_label = Label.new()
	target_label.clip_text = true
	target_label.add_theme_font_size_override("font_size", 14)
	target_label.add_theme_color_override("font_color", Color("#6D4C41"))
	profile.add_child(target_label)

	var stats := GridContainer.new()
	stats.columns = 2
	stats.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stats.add_theme_constant_override("h_separation", 8)
	stats.add_theme_constant_override("v_separation", 7)
	row.add_child(stats)

	var stamina_stat := _build_progress_stat("STAMINA", Color("#16A34A"))
	stamina_value_label = stamina_stat["label"] as Label
	stamina_bar = stamina_stat["bar"] as ProgressBar
	stats.add_child(stamina_stat["card"] as Control)

	var focus_stat := _build_progress_stat("FOKUS", Color("#2563EB"))
	focus_value_label = focus_stat["label"] as Label
	focus_bar = focus_stat["bar"] as ProgressBar
	stats.add_child(focus_stat["card"] as Control)

	var stress_stat := _build_progress_stat("STRESS", Color("#EA580C"))
	stress_value_label = stress_stat["label"] as Label
	stress_bar = stress_stat["bar"] as ProgressBar
	stats.add_child(stress_stat["card"] as Control)

	stats.add_child(_build_money_stat())
	return panel


func _build_progress_stat(title_text: String, fill_color: Color) -> Dictionary:
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(290, 44)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FDE68A"), Color("#92400E"), 1, 7, 6)
	)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 7)
	card.add_child(row)

	var value_label := Label.new()
	value_label.text = title_text
	value_label.custom_minimum_size.x = 145
	value_label.clip_text = true
	value_label.add_theme_font_size_override("font_size", 12)
	value_label.add_theme_color_override("font_color", Color("#3E2723"))
	row.add_child(value_label)

	var bar := ProgressBar.new()
	bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bar.custom_minimum_size = Vector2(100, 14)
	bar.show_percentage = false
	bar.add_theme_stylebox_override(
		"background",
		_panel_style(Color("#E7E5E4"), Color("#92400E"), 1, 5, 0)
	)
	bar.add_theme_stylebox_override(
		"fill",
		_panel_style(fill_color, fill_color, 0, 5, 0)
	)
	row.add_child(bar)

	return {"card": card, "label": value_label, "bar": bar}


func _build_money_stat() -> PanelContainer:
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(290, 44)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FDE68A"), Color("#92400E"), 1, 7, 6)
	)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	card.add_child(row)

	var values := VBoxContainer.new()
	values.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	values.add_theme_constant_override("separation", 0)
	row.add_child(values)

	money_label = Label.new()
	money_label.add_theme_font_size_override("font_size", 13)
	money_label.add_theme_color_override("font_color", Color("#3E2723"))
	values.add_child(money_label)

	score_label = Label.new()
	score_label.add_theme_font_size_override("font_size", 12)
	score_label.add_theme_color_override("font_color", Color("#3E2723"))
	values.add_child(score_label)

	var badge := PanelContainer.new()
	badge.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#92400E"), 1, 6, 4)
	)
	row.add_child(badge)
	target_badge = Label.new()
	target_badge.custom_minimum_size.x = 54
	target_badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	target_badge.add_theme_font_size_override("font_size", 11)
	target_badge.add_theme_color_override("font_color", Color("#3E2723"))
	badge.add_child(target_badge)
	return card


func _build_study_room(stage: Control) -> void:
	var wall := ColorRect.new()
	wall.color = Color("#FDF6E3")
	wall.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	wall.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(wall)

	_add_room_block(stage, Vector2(0, 382), Vector2(1280, 153), Color("#C98A58"))
	_add_room_block(stage, Vector2(0, 382), Vector2(1280, 7), Color("#92400E"))
	for x in [80, 320, 560, 800, 1040]:
		_add_room_block(stage, Vector2(x, 390), Vector2(2, 145), Color("#B7794B"))

	_build_window(stage)
	_build_calendar(stage)
	_build_books(stage)
	_build_desk(stage)
	_build_fan(stage)
	_build_narrative_card(stage)
	_build_action_buttons(stage)


func _build_window(stage: Control) -> void:
	var frame := _room_panel(
		stage,
		Vector2(58, 34),
		Vector2(250, 188),
		Color("#92400E"),
		Color("#6B3F24"),
		4
	)
	var contents := Control.new()
	contents.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	frame.add_child(contents)
	var sky := ColorRect.new()
	sky.color = Color("#BFDBFE")
	sky.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	sky.mouse_filter = Control.MOUSE_FILTER_IGNORE
	contents.add_child(sky)

	var sunlight := ColorRect.new()
	sunlight.color = Color("#FDE68A")
	sunlight.position = Vector2(150, 16)
	sunlight.size = Vector2(54, 54)
	sunlight.mouse_filter = Control.MOUSE_FILTER_IGNORE
	contents.add_child(sunlight)
	_add_room_block(contents, Vector2(117, 0), Vector2(8, 188), Color("#92400E"))
	_add_room_block(contents, Vector2(0, 88), Vector2(250, 8), Color("#92400E"))


func _build_calendar(stage: Control) -> void:
	var calendar := _room_panel(
		stage,
		Vector2(363, 42),
		Vector2(124, 160),
		Color("#FFFBEB"),
		Color("#92400E"),
		2
	)
	var contents := Control.new()
	contents.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	calendar.add_child(contents)
	var heading := Label.new()
	heading.text = "KALENDER"
	heading.position = Vector2(10, 8)
	heading.size = Vector2(102, 24)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 13)
	heading.add_theme_color_override("font_color", Color("#3E2723"))
	contents.add_child(heading)

	calendar_day_label = Label.new()
	calendar_day_label.position = Vector2(8, 43)
	calendar_day_label.size = Vector2(108, 78)
	calendar_day_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	calendar_day_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	calendar_day_label.add_theme_font_size_override("font_size", 25)
	calendar_day_label.add_theme_color_override("font_color", Color("#C2410C"))
	contents.add_child(calendar_day_label)


func _build_books(stage: Control) -> void:
	var books := [
		{"text": "WANGSIT UTBK", "color": Color("#DC6B3F"), "pos": Vector2(320, 238), "size": Vector2(180, 22)},
		{"text": "PENALARAN UMUM", "color": Color("#256D85"), "pos": Vector2(330, 260), "size": Vector2(188, 22)},
		{"text": "LITERASI & NUMERASI", "color": Color("#D6A53B"), "pos": Vector2(338, 282), "size": Vector2(196, 22)},
	]
	for book in books:
		var book_position: Vector2 = book["pos"]
		var book_size: Vector2 = book["size"]
		var book_color: Color = book["color"]
		var panel := _room_panel(
			stage,
			book_position,
			book_size,
			book_color,
			Color("#6B3F24"),
			2
		)
		var label := Label.new()
		label.text = book["text"]
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.add_theme_font_size_override("font_size", 12)
		label.add_theme_color_override("font_color", Color("#FFFBEB"))
		panel.add_child(label)


func _build_desk(stage: Control) -> void:
	_add_room_block(stage, Vector2(250, 314), Vector2(780, 20), Color("#A85F32"))
	_add_room_block(stage, Vector2(270, 334), Vector2(740, 56), Color("#B96E3D"))
	_add_room_block(stage, Vector2(292, 390), Vector2(25, 50), Color("#8C4B2B"))
	_add_room_block(stage, Vector2(962, 390), Vector2(25, 50), Color("#8C4B2B"))
	_add_room_block(stage, Vector2(270, 387), Vector2(740, 6), Color("#6B3F24"))


func _build_fan(stage: Control) -> void:
	var fan_head := _room_panel(
		stage,
		Vector2(900, 220),
		Vector2(82, 82),
		Color("#E7E5E4"),
		Color("#6B3F24"),
		2
	)
	var fan_glyph := Label.new()
	fan_glyph.text = "✿"
	fan_glyph.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fan_glyph.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	fan_glyph.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	fan_glyph.add_theme_font_size_override("font_size", 43)
	fan_glyph.add_theme_color_override("font_color", Color("#256D85"))
	fan_head.add_child(fan_glyph)
	_add_room_block(stage, Vector2(938, 300), Vector2(7, 35), Color("#6B3F24"))
	_add_room_block(stage, Vector2(918, 331), Vector2(48, 8), Color("#6B3F24"))


func _build_narrative_card(stage: Control) -> void:
	var card := _room_panel(
		stage,
		Vector2(533, 128),
		Vector2(380, 82),
		Color("#FFFBEB"),
		Color("#92400E"),
		2
	)
	narrative_label = Label.new()
	narrative_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	narrative_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	narrative_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	narrative_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	narrative_label.add_theme_font_size_override("font_size", 16)
	narrative_label.add_theme_color_override("font_color", Color("#3E2723"))
	card.add_child(narrative_label)

	var pulse := create_tween().set_loops()
	pulse.tween_property(card, "modulate", Color(1, 1, 1, 0.9), 1.1)
	pulse.tween_property(card, "modulate", Color.WHITE, 1.1)


func _build_action_buttons(stage: Control) -> void:
	var row := HBoxContainer.new()
	row.anchor_left = 0.0
	row.anchor_top = 1.0
	row.anchor_right = 1.0
	row.anchor_bottom = 1.0
	row.offset_left = 28
	row.offset_top = -96
	row.offset_right = -28
	row.offset_bottom = -12
	row.add_theme_constant_override("separation", 12)
	stage.add_child(row)

	var actions := [
		{
			"text": "📚  BELAJAR UTBK\n+12–18 SKOR • −15 STAMINA\n+8 STRESS",
			"callback": Callable(self, "_on_study_pressed"),
		},
		{
			"text": "👟  OLAHRAGA\n+5 MAX • +10 STA/FOKUS\n−12 STRESS",
			"callback": Callable(self, "_on_sport_pressed"),
		},
		{
			"text": "🛏  ISTIRAHAT\n+45 STAMINA\n−25 STRESS",
			"callback": Callable(self, "_on_rest_pressed"),
		},
		{
			"text": "🪙  KERJA & TOKO\nKERJA +Rp 30.000\nTOKO TANPA HARI",
			"callback": Callable(self, "_open_work_shop_modal"),
		},
	]
	for action in actions:
		var button := Button.new()
		button.text = action["text"]
		var action_callback: Callable = action["callback"]
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.custom_minimum_size = Vector2(280, 82)
		button.add_theme_font_size_override("font_size", 12)
		button.add_theme_color_override("font_color", Color("#3E2723"))
		button.add_theme_stylebox_override(
			"normal",
			_panel_style(Color("#FFFBEB"), Color("#92400E"), 2, 12, 8)
		)
		button.add_theme_stylebox_override(
			"hover",
			_panel_style(Color("#FEF3C7"), Color("#92400E"), 2, 12, 8)
		)
		button.add_theme_stylebox_override(
			"pressed",
			_panel_style(Color("#FDE68A"), Color("#92400E"), 2, 12, 8)
		)
		button.pressed.connect(action_callback)
		row.add_child(button)
		action_buttons.append(button)


func _build_news_ticker() -> PanelContainer:
	var ticker := PanelContainer.new()
	ticker.custom_minimum_size = Vector2(0, 60)
	ticker.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#C2410C"), Color("#92400E"), 2, 0, 12)
	)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	ticker.add_child(row)

	var heading := Label.new()
	heading.text = "BERITA"
	heading.custom_minimum_size.x = 94
	heading.add_theme_font_size_override("font_size", 18)
	heading.add_theme_color_override("font_color", Color("#FFFBEB"))
	row.add_child(heading)

	news_clip_container = Control.new()
	news_clip_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	news_clip_container.custom_minimum_size.y = 32
	news_clip_container.clip_contents = true
	news_clip_container.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(news_clip_container)

	news_label = Label.new()
	news_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	news_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	news_label.add_theme_font_size_override("font_size", 15)
	news_label.add_theme_color_override("font_color", Color("#FFFBEB"))
	news_clip_container.add_child(news_label)

	var majors_button := Button.new()
	majors_button.text = "LIHAT 4 PILIHAN PRODI"
	majors_button.custom_minimum_size = Vector2(220, 40)
	majors_button.add_theme_font_size_override("font_size", 13)
	majors_button.add_theme_color_override("font_color", Color("#3E2723"))
	majors_button.add_theme_stylebox_override(
		"normal",
		_panel_style(Color("#FFFBEB"), Color("#92400E"), 2, 8, 5)
	)
	majors_button.add_theme_stylebox_override(
		"hover",
		_panel_style(Color("#FEF3C7"), Color("#92400E"), 2, 8, 5)
	)
	majors_button.pressed.connect(_open_majors_modal)
	row.add_child(majors_button)
	_set_marquee_message(_pick_weighted_news())
	return ticker


func _room_panel(
	parent: Control,
	position: Vector2,
	panel_size: Vector2,
	fill: Color,
	border: Color,
	border_width: int
) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.position = position
	panel.size = panel_size
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(fill, border, border_width, 5, 3)
	)
	parent.add_child(panel)
	return panel


func _add_room_block(parent: Control, position: Vector2, block_size: Vector2, color: Color) -> void:
	var block := ColorRect.new()
	block.position = position
	block.size = block_size
	block.color = color
	block.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(block)


func _panel_style(
	fill: Color,
	border: Color,
	border_width: int,
	radius: int,
	padding: int
) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(radius)
	style.content_margin_left = padding
	style.content_margin_top = padding
	style.content_margin_right = padding
	style.content_margin_bottom = padding
	return style


func _update_ui() -> void:
	var visible_day: int = mini(GameData.current_day, GameData.max_days)
	var remaining: int = maxi(0, GameData.max_days - visible_day)
	day_label.text = "HARI KE-%d / %d (H-%d MENUJU UTBK)" % [
		visible_day,
		GameData.max_days,
		remaining,
	]

	var player_name: String = GameData.player_name.strip_edges()
	if player_name.is_empty():
		player_name = "Pejuang Baru"
	var origin: String = GameData.origin_title
	if origin.is_empty():
		origin = "Pejuang UTBK"
	identity_label.text = "%s  •  %s" % [player_name, origin]

	var target_name := "Belum ada prodi terkunci"
	if not GameData.selected_majors.is_empty():
		var first_major: Dictionary = GameData.selected_majors[0]
		target_name = "%s • %s • PG %d" % [
			first_major["ptn"],
			first_major["prodi"],
			first_major["passing_grade"],
		]
	target_label.text = "TARGET MAJOR: %s" % target_name

	stamina_value_label.text = "STAMINA: %d / %d" % [GameData.stamina, GameData.max_stamina]
	stamina_bar.max_value = maxi(1, GameData.max_stamina)
	stamina_bar.value = GameData.stamina
	focus_value_label.text = "FOKUS: %d%%" % GameData.fokus
	focus_bar.max_value = 100
	focus_bar.value = GameData.fokus
	stress_value_label.text = "STRESS: %d%%" % GameData.stress
	stress_bar.max_value = 100
	stress_bar.value = GameData.stress

	money_label.text = "UANG: Rp %s" % _format_money(GameData.uang_saku)
	score_label.text = "SKOR TO: %d" % GameData.skor_tryout
	if GameData.selected_majors.is_empty():
		target_badge.text = "PG\n—"
	else:
		target_badge.text = "PG\n%d" % GameData.selected_majors[0]["passing_grade"]

	if calendar_day_label != null:
		calendar_day_label.text = "H-%d\nHARI %d" % [remaining, visible_day]


func _format_money(amount: int) -> String:
	var digits := str(amount)
	var grouped := ""
	while digits.length() > 3:
		grouped = "." + digits.substr(digits.length() - 3, 3) + grouped
		digits = digits.substr(0, digits.length() - 3)
	return digits + grouped


func _set_narrative(message: String) -> void:
	if narrative_label != null:
		narrative_label.text = message


func _set_news(message: String) -> void:
	var player_name: String = GameData.player_name.strip_edges()
	if player_name.is_empty():
		player_name = "Pejuang UTBK"
	var breaking_news := "[BREAKING] %s baru saja beraksi: %s • %s" % [
		player_name,
		message,
		_pick_weighted_news(),
	]
	_set_marquee_message(breaking_news)
	_set_narrative(message)


func _process(delta: float) -> void:
	if news_label == null or news_clip_container == null:
		return
	if _marquee_needs_reset:
		_reset_marquee_position()
		return

	news_label.position.x -= 80.0 * delta
	if news_label.position.x < -news_label.size.x:
		_set_marquee_message(_pick_weighted_news())


func _set_marquee_message(message: String) -> void:
	if news_label == null:
		return
	news_label.text = message
	if news_clip_container.size.x <= 0.0:
		_marquee_needs_reset = true
		return
	_reset_marquee_position()


func _reset_marquee_position() -> void:
	if news_label == null or news_clip_container == null or news_clip_container.size.x <= 0.0:
		_marquee_needs_reset = true
		return
	news_label.size = Vector2(
		maxf(1.0, news_label.get_minimum_size().x),
		news_clip_container.size.y
	)
	news_label.position = Vector2(news_clip_container.size.x, 0.0)
	_marquee_needs_reset = false


func _pick_weighted_news() -> String:
	var news_pool: Array[String] = UTBK_NEWS if randi_range(1, 10) <= 7 else STUDENT_NEWS
	return news_pool[randi_range(0, news_pool.size() - 1)]


func _on_study_pressed() -> void:
	if _game_over:
		return
	var base_score: int = randi_range(12, 18)
	var earned_score: int = roundi(float(base_score) * float(GameData.fokus) / 70.0)
	GameData.skor_tryout += earned_score
	GameData.stamina -= 15
	GameData.stress += 8
	_clamp_stats()
	_advance_day("Belajar UTBK: Skor Tryout +%d, Stamina -15, Stress +8." % earned_score)


func _on_sport_pressed() -> void:
	if _game_over:
		return
	GameData.max_stamina += 5
	GameData.stamina += 10
	GameData.fokus += 10
	GameData.stress -= 12
	_clamp_stats()
	_advance_day("Olahraga selesai: Max Stamina +5, Stamina +10, Fokus +10, Stress -12.")


func _on_rest_pressed() -> void:
	if _game_over:
		return
	GameData.stamina += 45
	GameData.stress -= 25
	_clamp_stats()
	_advance_day("Istirahat total: Stamina +45 dan Stress -25.")


func _open_work_shop_modal() -> void:
	if _game_over:
		return
	_show_modal(
		"KERJA SAMPINGAN / TOKO BELAJAR",
		"Pilih cara mengisi hari ini. Kerja menghabiskan satu hari; belanja tidak memajukan hari.",
		[
			{
				"text": "KERJA SAMPINGAN  •  +Rp 30.000, -25 Stamina, +1 hari",
				"callback": Callable(self, "_do_side_work"),
			},
			{
				"text": "BUKA TOKO BELAJAR",
				"callback": Callable(self, "_open_shop_modal"),
			},
			{"text": "BATAL", "callback": Callable()},
		]
	)


func _do_side_work() -> void:
	if _game_over:
		return
	GameData.uang_saku += 30000
	GameData.stamina -= 25
	_clamp_stats()
	_advance_day("Kerja sampingan selesai: Uang +Rp 30.000, Stamina -25.")


func _open_shop_modal() -> void:
	_show_modal(
		"TOKO BELAJAR",
		"Belanja tidak memajukan hari. Pilih barang sesuai kebutuhanmu.",
		[
			{
				"text": "BUKU LATIHAN  •  Rp 15.000  |  Skor TO +10",
				"callback": Callable(self, "_purchase_item").bind("book"),
			},
			{
				"text": "BIMBEL INTENSIF  •  Rp 35.000  |  Fokus +15, Skor +5",
				"callback": Callable(self, "_purchase_item").bind("tutoring"),
			},
			{
				"text": "KOPI HANGAT  •  Rp 5.000  |  Stamina +15, Stress +4",
				"callback": Callable(self, "_purchase_item").bind("coffee"),
			},
			{"text": "KEMBALI", "callback": Callable(self, "_open_work_shop_modal")},
		]
	)


func _purchase_item(item_id: String) -> void:
	var cost: int
	match item_id:
		"book":
			cost = 15000
		"tutoring":
			cost = 35000
		"coffee":
			cost = 5000
		_:
			return

	if GameData.uang_saku < cost:
		_set_news("Uang saku belum cukup untuk membeli barang itu.")
		_update_ui()
		return

	GameData.uang_saku -= cost
	match item_id:
		"book":
			GameData.skor_tryout += 10
			_set_news("Buku latihan baru! Skor Tryout +10. Hari tidak bertambah.")
		"tutoring":
			GameData.fokus += 15
			GameData.skor_tryout += 5
			_set_news("Sesi bimbel selesai! Fokus +15 dan Skor Tryout +5.")
		"coffee":
			GameData.stamina += 15
			GameData.stress += 4
			_set_news("Kopi hangat menemani belajar: Stamina +15, Stress +4.")
	_clamp_stats()
	_update_ui()
	if _is_burnout():
		_trigger_burnout()


func _advance_day(action_message: String) -> void:
	GameData.current_day += 1
	var event_message := _roll_daily_event()
	var full_message := action_message
	if not event_message.is_empty():
		full_message += "  " + event_message
	_clamp_stats()
	_set_news(full_message)
	_update_ui()

	if _is_burnout():
		_trigger_burnout()
	elif GameData.current_day > GameData.max_days:
		_show_endgame()


func _roll_daily_event() -> String:
	var roll := randi_range(0, 99)
	if roll < 8:
		GameData.skor_tryout = maxi(0, GameData.skor_tryout - 6)
		GameData.fokus -= 5
		return "[EVENT] Mati lampu pas lagi TO: Skor -6, Fokus -5."
	if roll < 16:
		GameData.skor_tryout += 8
		GameData.fokus += 5
		return "[EVENT] Dapat tips dari grup ambis: Skor +8, Fokus +5."
	if roll < 23:
		GameData.stamina -= 8
		GameData.stress += 4
		return "[EVENT] Disuruh emak beli gas: Stamina -8, Stress +4."
	return ""


func _clamp_stats() -> void:
	GameData.stamina = clampi(GameData.stamina, 0, maxi(1, GameData.max_stamina))
	GameData.fokus = clampi(GameData.fokus, 0, 100)
	GameData.stress = clampi(GameData.stress, 0, 100)


func _is_burnout() -> bool:
	return GameData.stamina <= 0 or GameData.stress >= 100


func _trigger_burnout() -> void:
	GameData.current_day += 2
	GameData.stamina = mini(50, maxi(1, GameData.max_stamina))
	GameData.stress = 40
	_update_ui()
	_set_news("BURNOUT / SAKIT! Istirahat total selama 2 hari.")
	_show_modal(
		"BURNOUT / SAKIT!",
		"Kamu terpaksa istirahat total selama 2 hari. Stamina pulih ke 50, Stress turun ke 40. Hari perjuangan bertambah 2 hari.",
		[{"text": "LANJUTKAN", "callback": Callable(self, "_after_burnout")}]
	)


func _after_burnout() -> void:
	if GameData.current_day > GameData.max_days:
		_show_endgame()
	else:
		_update_ui()


func _show_endgame() -> void:
	if _game_over:
		return
	_game_over = true
	for button in action_buttons:
		button.disabled = true

	var result := "GAGAL!"
	var details := "Skor Tryout %d belum mencapai passing grade pilihan yang dikunci." % GameData.skor_tryout
	var passed_major: Dictionary = {}
	for major in GameData.selected_majors:
		if GameData.skor_tryout >= int(major["passing_grade"]):
			passed_major = major
			break

	if not passed_major.is_empty():
		var rank := int(passed_major["rank"])
		result = "LOLOS!"
		details = "Selamat! Kamu lolos Pilihan %d: %s — %s. Skor %d memenuhi PG %d." % [
			rank,
			passed_major["ptn"],
			passed_major["prodi"],
			GameData.skor_tryout,
			passed_major["passing_grade"],
		]
	elif GameData.selected_majors.is_empty():
		details = "Kamu belum mengunci pilihan prodi. Skor Tryout akhir: %d." % GameData.skor_tryout

	_set_news("HARI KE-100 SELESAI: %s Skor Tryout %d." % [result, GameData.skor_tryout])
	_show_modal(
		result,
		"%s\n\nRINGKASAN PERJUANGAN\nHari: %d / %d\nSkor Tryout: %d\nUang saku: Rp %s" % [
			details,
			GameData.max_days,
			GameData.max_days,
			GameData.skor_tryout,
			_format_money(GameData.uang_saku),
		],
		[{"text": "KEMBALI KE MAIN MENU", "callback": Callable(self, "_return_to_main_menu")}]
	)


func _return_to_main_menu() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _open_majors_modal() -> void:
	var details := ""
	for major in GameData.selected_majors:
		details += "Pilihan %d  •  %s — %s (%s)  •  Passing Grade %d\n" % [
			major["rank"],
			major["ptn"],
			major["prodi"],
			major["jenjang"],
			major["passing_grade"],
		]
	if details.is_empty():
		details = "Belum ada pilihan prodi yang dikunci. Kembali ke menu setup untuk memilih prodi."
	_show_modal(
		"4 PILIHAN PRODI SNBT",
		details,
		[{"text": "TUTUP", "callback": Callable()}]
	)


func _show_modal(title_text: String, body_text: String, actions: Array[Dictionary]) -> void:
	if modal_overlay != null and is_instance_valid(modal_overlay):
		modal_overlay.queue_free()

	modal_overlay = Control.new()
	modal_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	modal_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	modal_overlay.z_index = 20
	add_child(modal_overlay)

	var backdrop := ColorRect.new()
	backdrop.color = Color(0, 0, 0, 0.62)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	modal_overlay.add_child(backdrop)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	modal_overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size.x = 550
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#92400E"), 3, 14, 20)
	)
	center.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 12)
	panel.add_child(content)

	var title := Label.new()
	title.text = title_text
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_font_size_override("font_size", 23)
	title.add_theme_color_override("font_color", Color("#3E2723"))
	content.add_child(title)

	var body := Label.new()
	body.text = body_text
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.custom_minimum_size.y = 72
	body.add_theme_font_size_override("font_size", 16)
	body.add_theme_color_override("font_color", Color("#3E2723"))
	content.add_child(body)

	for action in actions:
		var button := Button.new()
		button.text = action["text"]
		var callback: Callable = action["callback"]
		button.custom_minimum_size.y = 42
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.add_theme_font_size_override("font_size", 14)
		button.add_theme_color_override("font_color", Color("#3E2723"))
		button.add_theme_stylebox_override(
			"normal",
			_panel_style(Color("#FDE68A"), Color("#92400E"), 2, 8, 6)
		)
		button.add_theme_stylebox_override(
			"hover",
			_panel_style(Color("#FEF3C7"), Color("#92400E"), 2, 8, 6)
		)
		button.pressed.connect(_dispatch_modal_action.bind(callback))
		content.add_child(button)


func _dispatch_modal_action(callback: Callable) -> void:
	_dismiss_modal()
	if callback.is_valid():
		callback.call()


func _dismiss_modal() -> void:
	if modal_overlay != null and is_instance_valid(modal_overlay):
		modal_overlay.queue_free()
	modal_overlay = null
