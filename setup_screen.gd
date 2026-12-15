extends Control

const PTNS: Array[String] = [
	"Universitas Brawijaya",
	"ITS",
	"UGM",
	"UI",
	"ITB",
	"UNAIR",
]

const PROGRAMS: Array[Dictionary] = [
	{"name": "Teknik Komputer", "jenjang": "S1", "degree": "S1", "passing_grade": 665},
	{"name": "Teknik Informatika", "jenjang": "S1", "degree": "S1", "passing_grade": 710},
	{"name": "Kedokteran", "jenjang": "S1", "degree": "S1", "passing_grade": 745},
	{"name": "Manajemen", "jenjang": "S1", "degree": "S1", "passing_grade": 650},
	{"name": "Teknologi Informasi", "jenjang": "Vokasi", "degree": "D4", "passing_grade": 590},
	{"name": "Administrasi Bisnis", "jenjang": "Vokasi", "degree": "D3", "passing_grade": 550},
	{"name": "Akuntansi Terapan", "jenjang": "Vokasi", "degree": "D4", "passing_grade": 580},
]

const EMPTY_OPTION: String = "-- Kosong / Tidak Memilih --"

const ORIGINS: Array[Dictionary] = [
	{
		"id": "ambis",
		"title": "Anak Ambis Sekolah",
		"summary": "+50 Skor Awal, +15 Stress",
	},
	{
		"id": "gap_year",
		"title": "Pejuang Gap Year",
		"summary": "+80 Skor Awal, -15 Max Stamina",
	},
	{
		"id": "warnet",
		"title": "Anak Warnet Tobat",
		"summary": "+10 Stamina, +10 Fokus, -30 Skor Awal",
	},
]

var name_input: LineEdit
var gender_buttons: Dictionary = {}
var origin_buttons: Array[Button] = []
var origin_summary: Label
var ptn_selectors: Array[OptionButton] = []
var program_selectors: Array[OptionButton] = []
var validation_label: Label
var start_button: Button
var selected_origin: int = 0
var _form_valid: bool = false


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	size = Vector2(1280, 720)
	_build_ui()


func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#FDF6E3")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var bottom_strip := ColorRect.new()
	bottom_strip.color = Color("#D97736")
	bottom_strip.anchor_left = 0.0
	bottom_strip.anchor_top = 1.0
	bottom_strip.anchor_right = 1.0
	bottom_strip.anchor_bottom = 1.0
	bottom_strip.offset_top = -18.0
	bottom_strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bottom_strip)

	var margins := MarginContainer.new()
	margins.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margins.add_theme_constant_override("margin_left", 30)
	margins.add_theme_constant_override("margin_top", 20)
	margins.add_theme_constant_override("margin_right", 30)
	margins.add_theme_constant_override("margin_bottom", 32)
	add_child(margins)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margins.add_child(layout)

	layout.add_child(_build_header())

	var cards := HBoxContainer.new()
	cards.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cards.add_theme_constant_override("separation", 16)
	layout.add_child(cards)
	cards.add_child(_build_identity_card())
	cards.add_child(_build_choices_card())

	start_button = Button.new()
	start_button.text = "KUNCI PILIHAN & MULAI H-100!"
	start_button.custom_minimum_size = Vector2(0, 54)
	start_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	start_button.add_theme_font_size_override("font_size", 20)
	start_button.add_theme_color_override("font_color", Color.WHITE)
	start_button.add_theme_stylebox_override("normal", _button_style("#16A34A", "#15803D"))
	start_button.add_theme_stylebox_override("hover", _button_style("#15803D", "#166534"))
	start_button.add_theme_stylebox_override("pressed", _button_style("#166534", "#14532D"))
	start_button.disabled = true
	start_button.pressed.connect(_on_start_pressed)
	layout.add_child(start_button)

	_update_validation()


func _build_header() -> Control:
	var row := HBoxContainer.new()
	row.custom_minimum_size.y = 76
	row.add_theme_constant_override("separation", 16)

	var title_column := VBoxContainer.new()
	title_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title_column.add_theme_constant_override("separation", 4)
	row.add_child(title_column)

	var title := Label.new()
	title.text = "PENDAFTARAN SNBT • KUNCI 4 PILIHAN PRODI"
	title.add_theme_font_size_override("font_size", 25)
	title.add_theme_color_override("font_color", Color("#3E2723"))
	title_column.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Pilihan yang sudah dikunci tidak dapat diubah selama 100 hari perjuangan."
	subtitle.add_theme_font_size_override("font_size", 15)
	subtitle.add_theme_color_override("font_color", Color("#6D4C41"))
	title_column.add_child(subtitle)

	var back_button := Button.new()
	back_button.text = "← KEMBALI"
	back_button.custom_minimum_size = Vector2(150, 44)
	back_button.add_theme_color_override("font_color", Color("#3E2723"))
	back_button.add_theme_stylebox_override("normal", _button_style("#FFFBEB", "#92400E"))
	back_button.add_theme_stylebox_override("hover", _button_style("#FEF3C7", "#92400E"))
	back_button.pressed.connect(func() -> void:
		get_tree().change_scene_to_file("res://main_menu.tscn")
	)
	row.add_child(back_button)
	return row


func _build_identity_card() -> PanelContainer:
	var card := _make_card()
	card.custom_minimum_size.x = 430
	card.size_flags_horizontal = Control.SIZE_FILL

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	card.add_child(content)

	content.add_child(_make_section_title("IDENTITAS & LATAR BELAKANG"))

	var name_label := Label.new()
	name_label.text = "Nama Peserta UTBK"
	name_label.add_theme_color_override("font_color", Color("#3E2723"))
	content.add_child(name_label)

	name_input = LineEdit.new()
	name_input.placeholder_text = "Masukkan nama panggilanmu..."
	name_input.custom_minimum_size.y = 40
	var name_edit_style := _flat_style("#FFFBEB", "#92400E", 2)
	name_input.add_theme_stylebox_override("normal", name_edit_style)
	name_input.add_theme_stylebox_override("focus", name_edit_style)
	name_input.add_theme_stylebox_override("active", name_edit_style)
	name_input.add_theme_color_override("font_color", Color("#3E2723"))
	name_input.add_theme_color_override("font_placeholder_color", Color("#8D6E63"))
	name_input.text_changed.connect(func(_value: String) -> void:
		_update_validation()
	)
	content.add_child(name_input)

	var avatar_row := HBoxContainer.new()
	avatar_row.add_theme_constant_override("separation", 12)
	content.add_child(avatar_row)

	var portrait := PanelContainer.new()
	portrait.custom_minimum_size = Vector2(110, 86)
	portrait.add_theme_stylebox_override("panel", _flat_style("#FDE68A", "#92400E", 2))
	avatar_row.add_child(portrait)
	var portrait_label := Label.new()
	portrait_label.text = "✿\nPEJUANG\nSNBT"
	portrait_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	portrait_label.add_theme_font_size_override("font_size", 15)
	portrait_label.add_theme_color_override("font_color", Color("#3E2723"))
	portrait.add_child(portrait_label)

	var gender_column := VBoxContainer.new()
	gender_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gender_column.add_theme_constant_override("separation", 6)
	avatar_row.add_child(gender_column)
	var gender_label := Label.new()
	gender_label.text = "Pilih avatar"
	gender_label.add_theme_color_override("font_color", Color("#3E2723"))
	gender_column.add_child(gender_label)

	var gender_row := HBoxContainer.new()
	gender_row.add_theme_constant_override("separation", 8)
	gender_column.add_child(gender_row)
	var gender_group := ButtonGroup.new()
	for gender in ["Cowok", "Cewek"]:
		var button := Button.new()
		button.text = gender
		button.toggle_mode = true
		button.button_group = gender_group
		button.custom_minimum_size = Vector2(95, 38)
		_apply_dark_font_colors(button)
		button.add_theme_stylebox_override("normal", _button_style("#FFFBEB", "#92400E"))
		button.add_theme_stylebox_override("hover", _button_style("#FEF3C7", "#92400E"))
		button.add_theme_stylebox_override("pressed", _button_style("#FDE68A", "#92400E"))
		button.pressed.connect(_on_gender_selected.bind(gender))
		gender_row.add_child(button)
		gender_buttons[gender] = button
	gender_buttons["Cowok"].button_pressed = true

	content.add_child(_make_section_title("LATAR BELAKANG"))
	var origin_group := ButtonGroup.new()
	for index in ORIGINS.size():
		var origin: Dictionary = ORIGINS[index]
		var button := Button.new()
		button.text = "%s\n%s" % [origin["title"], origin["summary"]]
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.custom_minimum_size = Vector2(0, 61)
		button.toggle_mode = true
		button.button_group = origin_group
		button.add_theme_font_size_override("font_size", 14)
		_apply_dark_font_colors(button)
		button.add_theme_stylebox_override("normal", _button_style("#FFFBEB", "#92400E"))
		button.add_theme_stylebox_override("hover", _button_style("#FEF3C7", "#92400E"))
		button.add_theme_stylebox_override("pressed", _button_style("#FDE68A", "#92400E"))
		button.pressed.connect(_on_origin_selected.bind(index))
		content.add_child(button)
		origin_buttons.append(button)
	origin_buttons[0].button_pressed = true

	origin_summary = Label.new()
	origin_summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	origin_summary.add_theme_color_override("font_color", Color("#166534"))
	content.add_child(origin_summary)
	_update_origin_summary()
	return card


func _build_choices_card() -> PanelContainer:
	var card := _make_card()
	card.custom_minimum_size.x = 760
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	card.add_child(content)
	content.add_child(_make_section_title("PILIHAN PRODI SNBT (1–4 PRIORITAS)"))

	var rule := Label.new()
	rule.text = "Aturan 1–4 pilihan: isi berurutan dari Pilihan 1 tanpa kosong di antaranya. Maksimal 2 S1. 3 pilihan: wajib ≥1 S1 dan ≥1 vokasi (D3/D4). 4 pilihan: maksimal 2 S1, wajib vokasi (D3/D4) dan minimal 1 D3."
	rule.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rule.add_theme_font_size_override("font_size", 13)
	rule.add_theme_color_override("font_color", Color("#6D4C41"))
	content.add_child(rule)

	for rank in range(1, 5):
		var slot := HBoxContainer.new()
		slot.custom_minimum_size.y = 58
		slot.add_theme_constant_override("separation", 8)
		content.add_child(slot)

		var rank_label := Label.new()
		rank_label.text = "Pilihan %d" % rank
		rank_label.custom_minimum_size.x = 75
		rank_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		rank_label.add_theme_color_override("font_color", Color("#3E2723"))
		slot.add_child(rank_label)

		var ptn := OptionButton.new()
		ptn.clip_text = true
		ptn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		ptn.custom_minimum_size = Vector2(185, 40)
		ptn.add_item(EMPTY_OPTION)
		for university in PTNS:
			ptn.add_item(university)
		ptn.item_selected.connect(func(_index: int) -> void:
			_on_choice_selection_changed()
		)
		slot.add_child(ptn)
		ptn_selectors.append(ptn)
		_configure_option_button(ptn)

		var program := OptionButton.new()
		program.clip_text = true
		program.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		program.custom_minimum_size.y = 40
		program.add_item(EMPTY_OPTION)
		for item in PROGRAMS:
			var tier_label: String = item["degree"]
			if item["jenjang"] == "Vokasi":
				tier_label += " Vokasi"
			program.add_item("%s (%s) - PG %d" % [item["name"], tier_label, item["passing_grade"]])
		program.item_selected.connect(func(_index: int) -> void:
			_on_choice_selection_changed()
		)
		slot.add_child(program)
		program_selectors.append(program)
		_configure_option_button(program)

	_update_program_locks()
	validation_label = Label.new()
	validation_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	validation_label.custom_minimum_size.y = 40
	validation_label.add_theme_font_size_override("font_size", 14)
	content.add_child(validation_label)
	return card


func _make_card() -> PanelContainer:
	var card := PanelContainer.new()
	card.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var style := _flat_style("#FFFBEB", "#92400E", 3)
	style.content_margin_left = 16
	style.content_margin_top = 14
	style.content_margin_right = 16
	style.content_margin_bottom = 14
	card.add_theme_stylebox_override("panel", style)
	return card


func _make_section_title(text: String) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 17)
	label.add_theme_color_override("font_color", Color("#3E2723"))
	return label


func _flat_style(fill: String, border: String, border_width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(fill)
	style.border_color = Color(border)
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(10)
	return style


func _button_style(fill: String, border: String) -> StyleBoxFlat:
	var style := _flat_style(fill, border, 2)
	style.content_margin_left = 10
	style.content_margin_top = 6
	style.content_margin_right = 10
	style.content_margin_bottom = 6
	return style


func _apply_dark_font_colors(button: Button) -> void:
	button.add_theme_color_override("font_color", Color("#3E2723"))
	button.add_theme_color_override("font_hover_color", Color("#3E2723"))
	button.add_theme_color_override("font_pressed_color", Color("#3E2723"))
	button.add_theme_color_override("font_focus_color", Color("#3E2723"))
	button.add_theme_color_override("font_hover_pressed_color", Color("#3E2723"))


func _configure_option_button(option: OptionButton) -> void:
	var font_color := Color("#2D1B14")
	option.add_theme_color_override("font_color", font_color)
	option.add_theme_color_override("font_hover_color", font_color)
	option.add_theme_color_override("font_pressed_color", font_color)
	option.add_theme_color_override("font_focus_color", font_color)
	option.add_theme_color_override("font_hover_pressed_color", font_color)
	option.add_theme_color_override("font_disabled_color", Color("#9CA3AF"))
	option.add_theme_stylebox_override("normal", _option_button_style(Color("#FFFBEB")))
	option.add_theme_stylebox_override("hover", _option_button_style(Color("#FEF3C7")))
	option.add_theme_stylebox_override("pressed", _option_button_style(Color("#FDE68A")))
	option.add_theme_stylebox_override("disabled", _option_button_style(Color("#E7E5E4")))

	var popup := option.get_popup()
	if popup != null:
		popup.add_theme_color_override("font_color", font_color)
		popup.add_theme_color_override("font_hover_color", font_color)
		popup.add_theme_color_override("font_pressed_color", font_color)
		popup.add_theme_color_override("font_focus_color", font_color)
		popup.add_theme_color_override("font_hover_pressed_color", font_color)
		popup.add_theme_color_override("font_disabled_color", Color("#9CA3AF"))
		popup.add_theme_stylebox_override("panel", _option_button_style(Color("#FFFBEB")))


func _option_button_style(fill: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = Color("#92400E")
	style.set_border_width_all(2)
	style.set_corner_radius_all(8)
	return style


func _on_choice_selection_changed() -> void:
	_update_program_locks()
	_update_validation()


func _update_program_locks() -> void:
	for slot_index in range(program_selectors.size()):
		var other_s1_count := 0
		var other_filled_count := 0
		var other_has_d3 := false

		for other_index in range(program_selectors.size()):
			if other_index == slot_index:
				continue
			var other_ptn_index := ptn_selectors[other_index].selected
			var other_program_index := program_selectors[other_index].selected
			if other_ptn_index <= 0 or other_program_index <= 0:
				continue

			other_filled_count += 1
			var other_program: Dictionary = PROGRAMS[other_program_index - 1]
			var other_tier: String = other_program["degree"]
			if other_tier == "S1":
				other_s1_count += 1
			elif other_tier == "D3":
				other_has_d3 = true

		var must_choose_d3 := other_filled_count == 3 and not other_has_d3
		var current_ptn_index := ptn_selectors[slot_index].selected
		var program_selector := program_selectors[slot_index]
		for item_index in range(1, program_selector.item_count):
			var tier: String = PROGRAMS[item_index - 1]["degree"]
			var is_locked := (
				(other_s1_count >= 2 and tier == "S1")
				or (must_choose_d3 and tier != "D3")
			)

			if current_ptn_index > 0:
				for other_index in range(program_selectors.size()):
					if other_index == slot_index:
						continue
					if (
						ptn_selectors[other_index].selected == current_ptn_index
						and program_selectors[other_index].selected == item_index
					):
						is_locked = true
						break
			program_selector.set_item_disabled(item_index, is_locked)


func _on_gender_selected(gender: String) -> void:
	for key in gender_buttons:
		gender_buttons[key].button_pressed = key == gender


func _on_origin_selected(index: int) -> void:
	selected_origin = index
	for i in origin_buttons.size():
		origin_buttons[i].button_pressed = i == index
	_update_origin_summary()


func _update_origin_summary() -> void:
	var origin: Dictionary = ORIGINS[selected_origin]
	origin_summary.text = "Bonus aktif: %s" % origin["summary"]


func _analyze_choices() -> Dictionary:
	var choices: Array[Dictionary] = []
	var combinations: Dictionary = {}
	var duplicate_found := false
	var seen_empty := false
	var gap_found := false
	var incomplete_slot := -1
	var s1_count: int = 0
	var d3_count: int = 0
	var d4_count: int = 0

	for i in range(4):
		var ptn_index := ptn_selectors[i].selected
		var program_index := program_selectors[i].selected
		var ptn_filled := ptn_index > 0
		var program_filled := program_index > 0
		if ptn_filled != program_filled:
			incomplete_slot = i + 1
			continue
		if not ptn_filled:
			seen_empty = true
			continue
		if seen_empty:
			gap_found = true

		var university: String = PTNS[ptn_index - 1]
		var program: Dictionary = PROGRAMS[program_index - 1]
		var combination := "%s|%s" % [university, program["name"]]
		if combinations.has(combination):
			duplicate_found = true
		combinations[combination] = true

		choices.append({
			"rank": i + 1,
			"ptn": university,
			"prodi": program["name"],
			"jenjang": program["jenjang"],
			"passing_grade": program["passing_grade"],
		})

		match program["degree"]:
			"S1": s1_count += 1
			"D3": d3_count += 1
			"D4": d4_count += 1

	return {
		"choices": choices,
		"incomplete_slot": incomplete_slot,
		"gap_found": gap_found,
		"duplicate_found": duplicate_found,
		"s1_count": s1_count,
		"d3_count": d3_count,
		"d4_count": d4_count,
		"voc_count": d3_count + d4_count,
	}


func _update_validation() -> void:
	if validation_label == null or start_button == null:
		return

	var analysis := _analyze_choices()
	var total_count: int = analysis["choices"].size()
	var name_is_empty := name_input.text.strip_edges().is_empty()

	var warnings: Array[String] = []
	var valid := true

	if name_is_empty:
		valid = false
		warnings.append("nama peserta belum diisi")

	if analysis["incomplete_slot"] > 0:
		valid = false
		warnings.append("pilih PTN dan Prodi secara lengkap untuk Pilihan %d" % analysis["incomplete_slot"])
	elif analysis["gap_found"]:
		valid = false
		warnings.append("isi pilihan secara berurutan mulai dari Pilihan 1 tanpa kosong di antaranya")
	elif analysis["duplicate_found"]:
		valid = false
		warnings.append("kombinasi PTN dan Prodi tidak boleh duplikat")
	elif total_count == 0:
		valid = false
		warnings.append("Pilih minimal 1 program studi!")
	elif total_count == 3:
		if not (analysis["s1_count"] >= 1 and analysis["voc_count"] >= 1 and analysis["s1_count"] <= 2):
			valid = false
			warnings.append("dengan 3 pilihan: wajib ada minimal 1 S1 dan 1 vokasi (D3/D4), maksimal 2 S1")
	elif total_count == 4:
		if not (analysis["s1_count"] <= 2 and analysis["voc_count"] >= 1 and analysis["d3_count"] >= 1):
			valid = false
			warnings.append("dengan 4 pilihan: maksimal 2 S1, wajib ada vokasi (D3/D4) dan minimal 1 D3")

	start_button.disabled = not valid
	_form_valid = valid

	if valid:
		validation_label.text = "✓ %d pilihan prodi valid. Nama peserta siap dikunci." % total_count
		validation_label.add_theme_color_override("font_color", Color("#15803D"))
	else:
		if warnings.is_empty():
			validation_label.text = "Isi nama peserta dan minimal 1 pilihan prodi, mulai dari Pilihan 1."
		else:
			validation_label.text = "Perlu diperbaiki: " + ", ".join(warnings) + "."
		validation_label.add_theme_color_override("font_color", Color("#B91C1C"))


func _is_form_valid() -> bool:
	_update_validation()
	return _form_valid


func _on_start_pressed() -> void:
	if not _is_form_valid():
		return

	var analysis := _analyze_choices()
	var locked_choices: Array[Dictionary] = analysis["choices"]

	var origin: Dictionary = ORIGINS[selected_origin]
	GameData.reset_new_game()
	GameData.player_name = name_input.text.strip_edges()
	GameData.avatar_gender = "Cewek" if gender_buttons["Cewek"].button_pressed else "Cowok"
	GameData.origin_id = origin["id"]
	GameData.origin_title = origin["title"]
	GameData.selected_majors = locked_choices
	GameData.apply_origin_bonus(origin["id"])
	get_tree().change_scene_to_file("res://main.tscn")
