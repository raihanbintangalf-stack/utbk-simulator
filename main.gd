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
var clock_label: Label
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
var news_label: Label
var news_clip_container: Control
var stage_container: Control
var action_buttons: Array[Button] = []
var modal_overlay: Control
var _game_over: bool = false
var _marquee_needs_reset: bool = false
var _destination_transition_pending: bool = false


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	randomize()
	_build_ui()
	_update_ui()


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
	stage_container = stage
	_build_session_stage()
	layout.add_child(_build_news_ticker())


func _build_hud() -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 138)
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FDF6E3"), Color("#92400E"), 2, 0, 12)
	)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	panel.add_child(row)

	var profile := VBoxContainer.new()
	profile.custom_minimum_size.x = 560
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
	day_label.custom_minimum_size.x = 250
	day_label.add_theme_font_size_override("font_size", 14)
	day_label.add_theme_color_override("font_color", Color("#FFFBEB"))
	day_badge.add_child(day_label)

	var clock_badge := PanelContainer.new()
	clock_badge.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#1F4E45"), Color("#D6A53B"), 2, 7, 7)
	)
	identity_row.add_child(clock_badge)
	clock_label = Label.new()
	clock_label.custom_minimum_size.x = 230
	clock_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	clock_label.add_theme_font_size_override("font_size", 14)
	clock_label.add_theme_color_override("font_color", Color("#FFFBEB"))
	clock_badge.add_child(clock_label)

	identity_label = Label.new()
	identity_label.clip_text = true
	identity_label.add_theme_font_size_override("font_size", 13)
	identity_label.add_theme_color_override("font_color", Color("#3E2723"))
	profile.add_child(identity_label)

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


func _build_session_stage() -> void:
	if stage_container == null:
		return
	for child in stage_container.get_children():
		child.free()
	action_buttons.clear()

	match GameData.current_session:
		0:
			_build_morning_scene(stage_container)
		1:
			_build_afternoon_scene(stage_container)
		_:
			_build_night_scene(stage_container)


func _build_morning_scene(stage: Control) -> void:
	_add_full_background(stage, Color("#F7D9A5"))
	var chalkboard := _room_panel(
		stage, Vector2(70, 38), Vector2(500, 198),
		Color("#245448"), Color("#6B3F24"), 5
	)
	var board_text := Label.new()
	board_text.text = "RUANG KELAS\n\nPENALARAN • LITERASI • NUMERASI"
	board_text.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	board_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	board_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	board_text.add_theme_font_size_override("font_size", 21)
	board_text.add_theme_color_override("font_color", Color("#FFFBEB"))
	chalkboard.add_child(board_text)

	_room_panel(
		stage, Vector2(900, 38), Vector2(300, 198),
		Color("#BFDBFE"), Color("#92400E"), 5
	)
	_room_panel(
		stage, Vector2(1090, 60), Vector2(62, 62),
		Color("#FDE68A"), Color("#D97736"), 1
	)
	_add_room_block(stage, Vector2(1045, 38), Vector2(8, 198), Color("#92400E"))
	_add_room_block(stage, Vector2(900, 133), Vector2(300, 8), Color("#92400E"))

	var sunbeam := Polygon2D.new()
	sunbeam.polygon = PackedVector2Array([
		Vector2(990, 238), Vector2(1200, 238), Vector2(1115, 367), Vector2(1040, 367)
	])
	sunbeam.color = Color(1.0, 0.83, 0.45, 0.28)
	stage.add_child(sunbeam)

	var clock := _room_panel(
		stage, Vector2(650, 54), Vector2(110, 82),
		Color("#FFFBEB"), Color("#92400E"), 2
	)
	var clock_face := Label.new()
	clock_face.text = "07:00\n◷"
	clock_face.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	clock_face.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	clock_face.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	clock_face.add_theme_font_size_override("font_size", 20)
	clock_face.add_theme_color_override("font_color", Color("#3E2723"))
	clock.add_child(clock_face)

	_add_room_block(stage, Vector2(0, 310), Vector2(1280, 190), Color("#C98A58"))
	_add_room_block(stage, Vector2(80, 275), Vector2(450, 18), Color("#A85F32"))
	_add_room_block(stage, Vector2(105, 293), Vector2(18, 60), Color("#8C4B2B"))
	_add_room_block(stage, Vector2(487, 293), Vector2(18, 60), Color("#8C4B2B"))
	_add_room_block(stage, Vector2(620, 280), Vector2(180, 16), Color("#A85F32"))
	_add_room_block(stage, Vector2(640, 296), Vector2(16, 54), Color("#8C4B2B"))
	_add_room_block(stage, Vector2(765, 296), Vector2(16, 54), Color("#8C4B2B"))

	var title := Label.new()
	title.text = "SESI PAGI  •  PILIH KEGIATAN DI KELAS"
	title.position = Vector2(0, 8)
	title.size = Vector2(1280, 26)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 18)
	title.add_theme_color_override("font_color", Color("#5A321E"))
	stage.add_child(title)

	var actions := [
		{"text": "SIMAK PELAJARAN\n+10 SKOR TO • +5 FOKUS\n−10 STAMINA", "id": "lesson"},
		{"text": "DRILLING SOAL DIEM-DIEM\n+16 SKOR TO • −15 STAMINA\n+8 STRESS", "id": "drill"},
		{"text": "DISKUSI BARENG TEMAN\n+8 SKOR TO • +8 FOKUS\n−5 STRESS", "id": "discussion"},
		{"text": "TIDUR DI BANGKU BELAKANG\n+25 STAMINA\n−10 STRESS", "id": "nap"},
	]
	_add_choice_row(stage, actions, Callable(self, "_on_morning_action"), 118)


func _build_afternoon_scene(stage: Control) -> void:
	_add_full_background(stage, Color("#F4C982"))
	_room_panel(
		stage, Vector2(1030, 38), Vector2(82, 82),
		Color("#FDE68A"), Color("#D97736"), 1
	)
	var skyline := [
		{"x": 40, "y": 162, "w": 170, "h": 160, "c": Color("#C77C48")},
		{"x": 245, "y": 122, "w": 140, "h": 200, "c": Color("#AA6545")},
		{"x": 415, "y": 180, "w": 190, "h": 142, "c": Color("#D29455")},
		{"x": 680, "y": 142, "w": 165, "h": 180, "c": Color("#B8744A")},
		{"x": 920, "y": 174, "w": 150, "h": 148, "c": Color("#C77C48")},
		{"x": 1100, "y": 132, "w": 140, "h": 190, "c": Color("#AA6545")},
	]
	for building in skyline:
		_add_room_block(
			stage,
			Vector2(building["x"], building["y"]),
			Vector2(building["w"], building["h"]),
			building["c"]
		)
	_add_room_block(stage, Vector2(0, 315), Vector2(1280, 185), Color("#625B54"))
	_add_room_block(stage, Vector2(520, 315), Vector2(240, 185), Color("#514B46"))
	for x in [80, 300, 980, 1180]:
		_add_room_block(stage, Vector2(x, 355), Vector2(72, 10), Color("#FDE68A"))
	for y in [354, 382, 410, 438]:
		_add_room_block(stage, Vector2(624, y), Vector2(12, 18), Color("#FDE68A"))

	var title := Label.new()
	title.text = "SIANG-SORE  •  PILIH TUJUAN"
	title.position = Vector2(0, 24)
	title.size = Vector2(1280, 30)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 21)
	title.add_theme_color_override("font_color", Color("#5A321E"))
	stage.add_child(title)

	var destinations := [
		{"text": "TAMAN & GYM\n+5 MAX • +10 STAMINA\n+8 FOKUS • −12 STRESS", "id": "park"},
		{"text": "CAFE & WARKOP BELAJAR\n−Rp 15.000 • +14 SKOR TO\n+10 FOKUS • −8 STRESS", "id": "cafe"},
		{"text": "BIMBEL INTENSIF\n+18 SKOR TO • −20 STAMINA\n+10 STRESS", "id": "tutoring"},
		{"text": "KERJA PART-TIME\n+Rp 35.000 • −20 STAMINA\n+8 STRESS", "id": "work"},
	]
	_add_choice_row(stage, destinations, Callable(self, "_on_destination_action"), 124)


func _build_destination_backdrop(stage: Control, destination: String) -> void:
	var location_name := ""
	var ground_color := Color("#8C694A")
	match destination:
		"park":
			location_name = "TAMAN & GYM"
			_add_full_background(stage, Color("#CDE7B5"))
			ground_color = Color("#84A96B")
			for x in [125, 1020]:
				_add_room_block(stage, Vector2(x, 170), Vector2(18, 210), Color("#76533A"))
				_room_panel(
					stage, Vector2(x - 48, 132), Vector2(114, 92),
					Color("#4E8656"), Color("#76533A"), 2
				)
			_add_room_block(stage, Vector2(540, 180), Vector2(12, 150), Color("#4B5563"))
			_add_room_block(stage, Vector2(710, 180), Vector2(12, 150), Color("#4B5563"))
			_add_room_block(stage, Vector2(540, 180), Vector2(182, 12), Color("#4B5563"))
			_add_room_block(stage, Vector2(604, 192), Vector2(12, 108), Color("#D97736"))
			_add_room_block(stage, Vector2(590, 240), Vector2(40, 10), Color("#D97736"))
			_add_room_block(stage, Vector2(0, 340), Vector2(1280, 160), ground_color)
		"cafe":
			location_name = "CAFE & WARKOP BELAJAR"
			_add_full_background(stage, Color("#E9C99D"))
			ground_color = Color("#79543D")
			_room_panel(
				stage, Vector2(340, 82), Vector2(600, 235),
				Color("#A85F32"), Color("#6B3F24"), 4
			)
			_room_panel(
				stage, Vector2(385, 116), Vector2(510, 126),
				Color("#D6B888"), Color("#6B3F24"), 3
			)
			_add_room_block(stage, Vector2(425, 266), Vector2(430, 20), Color("#6B3F24"))
			_add_room_block(stage, Vector2(470, 286), Vector2(18, 52), Color("#6B3F24"))
			_add_room_block(stage, Vector2(790, 286), Vector2(18, 52), Color("#6B3F24"))
			_add_room_block(stage, Vector2(0, 338), Vector2(1280, 162), ground_color)
		"tutoring":
			location_name = "RUANG BIMBEL INTENSIF"
			_add_full_background(stage, Color("#F2DDB5"))
			ground_color = Color("#C98A58")
			_room_panel(
				stage, Vector2(260, 55), Vector2(760, 205),
				Color("#245448"), Color("#6B3F24"), 5
			)
			_add_room_block(stage, Vector2(0, 330), Vector2(1280, 170), ground_color)
			for x in [150, 490, 830]:
				_add_room_block(stage, Vector2(x, 285), Vector2(250, 18), Color("#A85F32"))
				_add_room_block(stage, Vector2(x + 24, 303), Vector2(16, 44), Color("#8C4B2B"))
				_add_room_block(stage, Vector2(x + 210, 303), Vector2(16, 44), Color("#8C4B2B"))
		"work":
			location_name = "TOKO RAMAI DI JALAN SORE"
			_add_full_background(stage, Color("#E8B16D"))
			ground_color = Color("#625B54")
			_room_panel(
				stage, Vector2(365, 72), Vector2(550, 265),
				Color("#D9904E"), Color("#6B3F24"), 4
			)
			_add_room_block(stage, Vector2(330, 205), Vector2(620, 38), Color("#B34B35"))
			_add_room_block(stage, Vector2(0, 338), Vector2(1280, 162), ground_color)
			var shop_sign := Label.new()
			shop_sign.text = "WARUNG SORE"
			shop_sign.position = Vector2(490, 104)
			shop_sign.size = Vector2(300, 45)
			shop_sign.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			shop_sign.add_theme_font_size_override("font_size", 25)
			shop_sign.add_theme_color_override("font_color", Color("#FFFBEB"))
			stage.add_child(shop_sign)
		_:
			return
	var location_label := Label.new()
	location_label.text = "%s — KEGIATAN BERHASIL" % location_name
	location_label.position = Vector2(0, 14)
	location_label.size = Vector2(1280, 30)
	location_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	location_label.add_theme_font_size_override("font_size", 20)
	location_label.add_theme_color_override("font_color", Color("#3E2723"))
	stage.add_child(location_label)
	var ground := ColorRect.new()
	ground.position = Vector2(0, 340)
	ground.size = Vector2(1280, 160)
	ground.color = ground_color
	ground.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(ground)


func _build_night_scene(stage: Control) -> void:
	_add_full_background(stage, Color("#192B43"))
	var window := _room_panel(
		stage, Vector2(870, 24), Vector2(340, 210),
		Color("#243C5A"), Color("#6B3F24"), 5
	)
	var stars := Label.new()
	stars.text = "✦       ·    ✧       ·     ✦\n\n    ·       ✦       ·"
	stars.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	stars.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stars.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	stars.add_theme_font_size_override("font_size", 25)
	stars.add_theme_color_override("font_color", Color("#FDE68A"))
	window.add_child(stars)
	_add_room_block(stage, Vector2(0, 340), Vector2(1280, 160), Color("#513B38"))
	_add_room_block(stage, Vector2(40, 300), Vector2(260, 38), Color("#8B5E4A"))
	_add_room_block(stage, Vector2(78, 338), Vector2(22, 72), Color("#6B463A"))
	_add_room_block(stage, Vector2(242, 338), Vector2(22, 72), Color("#6B463A"))

	_room_panel(
		stage, Vector2(350, 240), Vector2(75, 96),
		Color("#FDE68A"), Color("#A85F32"), 2
	)
	var lamp_glow := Polygon2D.new()
	lamp_glow.polygon = PackedVector2Array([
		Vector2(348, 336), Vector2(430, 336), Vector2(520, 495), Vector2(270, 495)
	])
	lamp_glow.color = Color(1.0, 0.79, 0.34, 0.22)
	stage.add_child(lamp_glow)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(center)
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(850, 414)
	card.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#D97736"), 3, 14, 18)
	)
	center.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	card.add_child(content)
	var heading := Label.new()
	heading.text = "RANGKUMAN HARI INI"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", Color("#3E2723"))
	content.add_child(heading)
	var summary := Label.new()
	summary.text = _daily_summary_text()
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.custom_minimum_size.y = 250
	summary.add_theme_font_size_override("font_size", 16)
	summary.add_theme_color_override("font_color", Color("#3E2723"))
	content.add_child(summary)
	var sleep_button := _make_choice_button(
		"TIDUR & LANJUT HARI BERIKUTNYA (22:00 WIB)\n+30 STAMINA • −10 STRESS",
		Callable(self, "_on_sleep_next_day"),
		Vector2(0, 68),
		Color("#D97736")
	)
	content.add_child(sleep_button)
	action_buttons.append(sleep_button)


func _add_choice_row(
	stage: Control,
	choices: Array,
	callback: Callable,
	button_height: float
) -> void:
	var row := HBoxContainer.new()
	row.anchor_left = 0.0
	row.anchor_top = 1.0
	row.anchor_right = 1.0
	row.anchor_bottom = 1.0
	row.offset_left = 24
	row.offset_top = -button_height - 12
	row.offset_right = -24
	row.offset_bottom = -12
	row.add_theme_constant_override("separation", 10)
	stage.add_child(row)
	for choice in choices:
		var button := _make_choice_button(
			choice["text"],
			callback.bind(choice["id"]),
			Vector2(0, button_height),
			Color("#FFFBEB")
		)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(button)
		action_buttons.append(button)


func _make_choice_button(
	button_text: String,
	callback: Callable,
	minimum_size: Vector2,
	fill_color: Color
) -> Button:
	var button := Button.new()
	button.text = button_text
	button.custom_minimum_size = minimum_size
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 13)
	button.add_theme_color_override("font_color", Color("#3E2723"))
	button.add_theme_color_override("font_hover_color", Color("#3E2723"))
	button.add_theme_stylebox_override(
		"normal",
		_panel_style(fill_color, Color("#92400E"), 2, 10, 8)
	)
	button.add_theme_stylebox_override(
		"hover",
		_panel_style(Color("#FDE68A"), Color("#92400E"), 2, 10, 8)
	)
	button.add_theme_stylebox_override(
		"pressed",
		_panel_style(Color("#D6A53B"), Color("#92400E"), 2, 10, 8)
	)
	button.pressed.connect(callback)
	return button


func _add_full_background(stage: Control, color: Color) -> void:
	var background := ColorRect.new()
	background.color = color
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(background)


func _daily_summary_text() -> String:
	var delta: Dictionary = GameData.daily_delta
	var events: Array = delta.get("events", [])
	var notes := "Aktivitas: Belum ada catatan."
	if not events.is_empty():
		var event_lines := ""
		for event in events:
			if not event_lines.is_empty():
				event_lines += "\n"
			event_lines += "• " + str(event)
		notes = "Aktivitas:\n" + event_lines
	return "Skor TO: %s\nStamina: %s\nMax Stamina: %s\nFokus: %s\nStress: %s\nUang: %s\n\n%s" % [
		_format_signed(int(delta.get("skor", 0))),
		_format_signed(int(delta.get("stamina", 0))),
		_format_signed(int(delta.get("max_stamina", 0))),
		_format_signed(int(delta.get("fokus", 0))),
		_format_signed(int(delta.get("stress", 0))),
		_format_money_delta(int(delta.get("uang", 0))),
		notes,
	]


func _format_signed(value: int) -> String:
	var sign_prefix := "+" if value >= 0 else "−"
	return "%s%d" % [sign_prefix, absi(value)]


func _format_money_delta(value: int) -> String:
	var sign_prefix := "+" if value >= 0 else "−"
	return "%sRp %s" % [sign_prefix, _format_money(absi(value))]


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
	panel_position: Vector2,
	panel_size: Vector2,
	fill: Color,
	border: Color,
	border_width: int
) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.position = panel_position
	panel.size = panel_size
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(fill, border, border_width, 5, 3)
	)
	parent.add_child(panel)
	return panel


func _add_room_block(parent: Control, block_position: Vector2, block_size: Vector2, color: Color) -> void:
	var block := ColorRect.new()
	block.position = block_position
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
	var session_names: Array[String] = ["SESI PAGI", "SESI SIANG-SORE", "SESI MALAM"]
	var session_index: int = clampi(GameData.current_session, 0, session_names.size() - 1)
	clock_label.text = "%s • %s" % [GameData.current_time_str, session_names[session_index]]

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

func _format_money(amount: int) -> String:
	var digits := str(amount)
	var grouped := ""
	while digits.length() > 3:
		grouped = "." + digits.substr(digits.length() - 3, 3) + grouped
		digits = digits.substr(0, digits.length() - 3)
	return digits + grouped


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


func _on_morning_action(action_id: String) -> void:
	if _game_over or GameData.current_session != 0:
		return

	var score_delta := 0
	var stamina_delta := 0
	var focus_delta := 0
	var stress_delta := 0
	var message := ""
	match action_id:
		"lesson":
			score_delta = 10
			stamina_delta = -10
			focus_delta = 5
			message = "Simak pelajaran: Skor TO +10, Fokus +5, Stamina -10."
		"drill":
			score_delta = 16
			stamina_delta = -15
			stress_delta = 8
			message = "Drilling soal diam-diam: Skor TO +16, Stamina -15, Stress +8."
		"discussion":
			score_delta = 8
			focus_delta = 8
			stress_delta = -5
			message = "Diskusi bareng teman: Skor TO +8, Fokus +8, Stress -5."
		"nap":
			stamina_delta = 25
			stress_delta = -10
			message = "Tidur di bangku belakang: Stamina +25, Stress -10."
		_:
			return

	GameData.record_daily_change(
		score_delta, stamina_delta, 0, focus_delta, stress_delta, 0, message
	)
	if _is_burnout():
		_trigger_burnout()
		return
	GameData.current_session = 1
	GameData.current_time_str = "14:30 WIB"
	_set_news(message)
	_update_ui()
	_build_session_stage()


func _on_destination_action(destination: String) -> void:
	if _game_over or GameData.current_session != 1 or _destination_transition_pending:
		return
	if destination == "cafe" and GameData.uang_saku < 15000:
		_set_news("Uang saku belum cukup untuk belajar di cafe (butuh Rp 15.000).")
		return

	var score_delta := 0
	var stamina_delta := 0
	var max_stamina_delta := 0
	var focus_delta := 0
	var stress_delta := 0
	var money_delta := 0
	var message := ""
	match destination:
		"park":
			max_stamina_delta = 5
			stamina_delta = 10
			focus_delta = 8
			stress_delta = -12
			message = "Taman & gym: Max Stamina +5, Stamina +10, Fokus +8, Stress -12."
		"cafe":
			score_delta = 14
			focus_delta = 10
			stress_delta = -8
			money_delta = -15000
			message = "Cafe & warkop belajar: Uang -Rp 15.000, Skor TO +14, Fokus +10, Stress -8."
		"tutoring":
			score_delta = 18
			stamina_delta = -20
			stress_delta = 10
			message = "Bimbel intensif: Skor TO +18, Stamina -20, Stress +10."
		"work":
			stamina_delta = -20
			stress_delta = 8
			money_delta = 35000
			message = "Kerja part-time: Uang +Rp 35.000, Stamina -20, Stress +8."
		_:
			return

	GameData.record_daily_change(
		score_delta,
		stamina_delta,
		max_stamina_delta,
		focus_delta,
		stress_delta,
		money_delta,
		message
	)
	_destination_transition_pending = true
	_set_news(message)
	_update_ui()
	for child in stage_container.get_children():
		child.free()
	action_buttons.clear()
	_build_destination_backdrop(stage_container, destination)
	await get_tree().create_timer(0.7).timeout
	_destination_transition_pending = false
	if not is_inside_tree() or _game_over:
		return
	if _is_burnout():
		_trigger_burnout()
		return
	GameData.current_session = 2
	GameData.current_time_str = "20:30 WIB"
	_update_ui()
	_build_session_stage()


func _on_sleep_next_day() -> void:
	if _game_over or GameData.current_session != 2:
		return
	if _is_burnout():
		_trigger_burnout()
		return
	GameData.record_daily_change(
		0, 30, 0, 0, -10, 0, "Tidur malam: Stamina +30, Stress -10."
	)
	GameData.current_day += 1
	GameData.reset_daily_delta()
	GameData.current_session = 0
	GameData.current_time_str = "07:00 WIB"
	_update_ui()
	_build_session_stage()

	if _is_burnout():
		_trigger_burnout()
	elif GameData.current_day > GameData.max_days:
		_show_endgame()
	else:
		_set_news("Hari baru dimulai pukul 07:00 WIB. Semangat menjalani sesi pagi!")


func _is_burnout() -> bool:
	return GameData.stamina <= 0 or GameData.stress >= 100


func _trigger_burnout() -> void:
	GameData.current_day += 2
	GameData.stamina = mini(50, maxi(1, GameData.max_stamina))
	GameData.stress = 40
	GameData.current_session = 0
	GameData.current_time_str = "07:00 WIB"
	GameData.reset_daily_delta()
	_destination_transition_pending = false
	_update_ui()
	_build_session_stage()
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
		_build_session_stage()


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


func _show_modal(title_text: String, body_text: String, actions: Array) -> void:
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
