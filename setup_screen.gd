extends Control

const PAS_FOTO_BACKGROUND_KEY_SHADER_CODE = """
shader_type canvas_item;

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	vec4 corner_top_left = texture(TEXTURE, vec2(0.01, 0.01));
	vec4 corner_top_right = texture(TEXTURE, vec2(0.99, 0.01));
	vec4 corner_bottom_left = texture(TEXTURE, vec2(0.01, 0.99));
	vec4 corner_bottom_right = texture(TEXTURE, vec2(0.99, 0.99));
	vec4 background_sample = (
		corner_top_left
		+ corner_top_right
		+ corner_bottom_left
		+ corner_bottom_right
	) * 0.25;

	float brightest = max(source.r, max(source.g, source.b));
	float darkest = min(source.r, min(source.g, source.b));
	float chroma = brightest - darkest;
	float close_to_background = 1.0 - smoothstep(
		0.08, 0.24, distance(source.rgb, background_sample.rgb)
	);
	float neutral_background = 1.0 - smoothstep(0.04, 0.14, chroma);
	float opaque_backdrop = smoothstep(0.75, 0.98, background_sample.a);
	float keyed_background = close_to_background * neutral_background * opaque_backdrop;

	COLOR = vec4(source.rgb, source.a * (1.0 - keyed_background)) * COLOR;
}
"""

class StudentPortraitFallback extends Control:
	var player_gender: String = "male"

	func _draw() -> void:
		var width := size.x
		var height := size.y
		var center_x := width * 0.5
		draw_colored_polygon(PackedVector2Array([
			Vector2(width * 0.16, height),
			Vector2(width * 0.22, height * 0.76),
			Vector2(width * 0.37, height * 0.65),
			Vector2(width * 0.63, height * 0.65),
			Vector2(width * 0.78, height * 0.76),
			Vector2(width * 0.84, height),
		]), Color("#C2410C"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(width * 0.42, height * 0.68),
			Vector2(center_x, height * 0.78),
			Vector2(width * 0.58, height * 0.68),
			Vector2(width * 0.55, height * 0.64),
			Vector2(width * 0.45, height * 0.64),
		]), Color("#FDF6E3"))
		draw_rect(
			Rect2(width * 0.44, height * 0.52, width * 0.12, height * 0.17),
			Color("#C98A58")
		)
		draw_circle(Vector2(center_x, height * 0.39), width * 0.2, Color("#D9A47F"))
		var hair_color := Color("#2D1B14")
		if player_gender == "female":
			draw_colored_polygon(PackedVector2Array([
				Vector2(width * 0.29, height * 0.45),
				Vector2(width * 0.28, height * 0.31),
				Vector2(width * 0.36, height * 0.2),
				Vector2(width * 0.62, height * 0.2),
				Vector2(width * 0.72, height * 0.33),
				Vector2(width * 0.7, height * 0.55),
				Vector2(width * 0.62, height * 0.57),
				Vector2(width * 0.64, height * 0.36),
				Vector2(width * 0.48, height * 0.32),
				Vector2(width * 0.36, height * 0.39),
				Vector2(width * 0.36, height * 0.56),
			]), hair_color)
		else:
			draw_colored_polygon(PackedVector2Array([
				Vector2(width * 0.31, height * 0.39),
				Vector2(width * 0.34, height * 0.25),
				Vector2(width * 0.45, height * 0.2),
				Vector2(width * 0.61, height * 0.23),
				Vector2(width * 0.69, height * 0.35),
				Vector2(width * 0.59, height * 0.33),
				Vector2(width * 0.48, height * 0.3),
				Vector2(width * 0.39, height * 0.36),
			]), hair_color)
		draw_circle(Vector2(width * 0.43, height * 0.4), width * 0.014, Color("#2D1B14"))
		draw_circle(Vector2(width * 0.57, height * 0.4), width * 0.014, Color("#2D1B14"))
		draw_line(
			Vector2(width * 0.46, height * 0.48),
			Vector2(width * 0.54, height * 0.48),
			Color("#92400E"),
			maxf(1.0, width * 0.012)
		)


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
var portrait_frame: PanelContainer
var portrait_backdrop: ColorRect
var portrait_texture: TextureRect
var portrait_fallback: StudentPortraitFallback
var origin_buttons: Array[Button] = []
var origin_summary: Label
var ptn_selectors: Array[OptionButton] = []
var program_selectors: Array[OptionButton] = []
var ptn_options: Array[Dictionary] = []
var program_options: Array = []
var validation_label: Label
var start_button: Button
var selected_origin: int = 0
var _form_valid: bool = false


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	randomize()
	ptn_options = GameData.get_snbt_ptns()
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
	margins.add_theme_constant_override("margin_left", 24)
	margins.add_theme_constant_override("margin_top", 14)
	margins.add_theme_constant_override("margin_right", 24)
	margins.add_theme_constant_override("margin_bottom", 20)
	add_child(margins)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	margins.add_child(layout)

	layout.add_child(_build_header())

	var form_scroll := ScrollContainer.new()
	form_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	form_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	form_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	form_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	layout.add_child(form_scroll)

	var cards := HBoxContainer.new()
	cards.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cards.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cards.add_theme_constant_override("separation", 12)
	form_scroll.add_child(cards)
	cards.add_child(_build_identity_card())
	cards.add_child(_build_choices_card())

	start_button = Button.new()
	start_button.text = "KUNCI PILIHAN & MULAI H-100!"
	start_button.custom_minimum_size = Vector2(0, 50)
	start_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	start_button.add_theme_font_size_override("font_size", 18)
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
	row.custom_minimum_size.y = 66
	row.add_theme_constant_override("separation", 12)

	var title_column := VBoxContainer.new()
	title_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title_column.add_theme_constant_override("separation", 4)
	row.add_child(title_column)

	var title := Label.new()
	title.text = "PENDAFTARAN SNBT • KUNCI 4 PILIHAN PRODI"
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_color_override("font_color", Color("#3E2723"))
	title_column.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Pilihan yang sudah dikunci tidak dapat diubah selama 100 hari perjuangan."
	subtitle.add_theme_font_size_override("font_size", 13)
	subtitle.add_theme_color_override("font_color", Color("#6D4C41"))
	title_column.add_child(subtitle)

	var back_button := Button.new()
	back_button.text = "← KEMBALI"
	back_button.custom_minimum_size = Vector2(150, 40)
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
	content.add_theme_constant_override("separation", 8)
	card.add_child(content)

	content.add_child(_make_section_title("IDENTITAS & LATAR BELAKANG"))

	var name_label := Label.new()
	name_label.text = "Nama Peserta UTBK"
	name_label.add_theme_color_override("font_color", Color("#3E2723"))
	content.add_child(name_label)

	name_input = LineEdit.new()
	name_input.placeholder_text = "Masukkan nama panggilanmu..."
	name_input.custom_minimum_size.y = 36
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
	avatar_row.add_theme_constant_override("separation", 8)
	content.add_child(avatar_row)

	portrait_frame = PanelContainer.new()
	portrait_frame.custom_minimum_size = Vector2(126, 164)
	avatar_row.add_child(portrait_frame)
	var portrait := Control.new()
	portrait.clip_contents = true
	portrait.custom_minimum_size = Vector2(112, 150)
	portrait_frame.add_child(portrait)
	portrait_backdrop = ColorRect.new()
	portrait_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	portrait_backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	portrait.add_child(portrait_backdrop)
	portrait_fallback = StudentPortraitFallback.new()
	portrait_fallback.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	portrait_fallback.mouse_filter = Control.MOUSE_FILTER_IGNORE
	portrait.add_child(portrait_fallback)
	portrait_texture = TextureRect.new()
	portrait_texture.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	portrait_texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait_texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait_texture.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	portrait_texture.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var portrait_shader := Shader.new()
	portrait_shader.code = PAS_FOTO_BACKGROUND_KEY_SHADER_CODE
	var portrait_material := ShaderMaterial.new()
	portrait_material.shader = portrait_shader
	portrait_texture.material = portrait_material
	portrait.add_child(portrait_texture)

	var gender_column := VBoxContainer.new()
	gender_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gender_column.add_theme_constant_override("separation", 4)
	avatar_row.add_child(gender_column)
	var gender_label := Label.new()
	gender_label.text = "Jenis Kelamin"
	gender_label.add_theme_color_override("font_color", Color("#3E2723"))
	gender_column.add_child(gender_label)

	var gender_row := HBoxContainer.new()
	gender_row.add_theme_constant_override("separation", 6)
	gender_column.add_child(gender_row)
	var gender_group := ButtonGroup.new()
	for gender in ["Laki-laki", "Perempuan"]:
		var button := Button.new()
		button.text = gender
		button.toggle_mode = true
		button.button_group = gender_group
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.custom_minimum_size = Vector2(112, 36)
		_apply_dark_font_colors(button)
		button.add_theme_stylebox_override("normal", _button_style("#FFFBEB", "#92400E"))
		button.add_theme_stylebox_override("hover", _button_style("#FEF3C7", "#92400E"))
		button.add_theme_stylebox_override("pressed", _button_style("#FDE68A", "#92400E"))
		button.pressed.connect(_on_gender_selected.bind(gender))
		gender_row.add_child(button)
		gender_buttons[gender] = button
	var initial_gender := "Perempuan" if GameData.player_gender == "female" else "Laki-laki"
	gender_buttons[initial_gender].button_pressed = true
	_on_gender_selected(initial_gender)

	content.add_child(_make_section_title("LATAR BELAKANG"))
	var origin_group := ButtonGroup.new()
	for index in ORIGINS.size():
		var origin: Dictionary = ORIGINS[index]
		var button := Button.new()
		button.text = "%s\n%s" % [origin["title"], origin["summary"]]
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.custom_minimum_size = Vector2(0, 56)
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
	content.add_theme_constant_override("separation", 7)
	card.add_child(content)
	content.add_child(_make_section_title("PILIHAN PRODI SNBT (1–4 PRIORITAS)"))

	var rule := Label.new()
	rule.text = "Aturan 1–4 pilihan: isi berurutan dari Pilihan 1 tanpa kosong di antaranya. Maksimal 2 S1. 3 pilihan: wajib ≥1 S1 dan ≥1 vokasi (D3/D4). 4 pilihan: maksimal 2 S1, wajib vokasi (D3/D4) dan minimal 1 D3."
	rule.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rule.add_theme_font_size_override("font_size", 13)
	rule.add_theme_color_override("font_color", Color("#6D4C41"))
	content.add_child(rule)
	if ptn_options.is_empty():
		var data_warning := Label.new()
		data_warning.text = "Data PTN/prodi SNBT tidak tersedia. Periksa file data di res://data/."
		data_warning.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		data_warning.add_theme_color_override("font_color", Color("#B91C1C"))
		content.add_child(data_warning)

	for rank in range(1, 5):
		var slot_index := rank - 1
		var slot := HBoxContainer.new()
		slot.custom_minimum_size.y = 52
		slot.add_theme_constant_override("separation", 6)
		content.add_child(slot)

		var rank_label := Label.new()
		rank_label.text = "Pilihan %d" % rank
		rank_label.custom_minimum_size.x = 75
		rank_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		rank_label.add_theme_color_override("font_color", Color("#3E2723"))
		slot.add_child(rank_label)

		var ptn := OptionButton.new()
		ptn.clip_text = true
		ptn.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		ptn.fit_to_longest_item = false
		ptn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		ptn.custom_minimum_size = Vector2(185, 36)
		ptn.add_item(EMPTY_OPTION)
		for university in ptn_options:
			ptn.add_item(str(university.get("name", "")))
		ptn.item_selected.connect(_on_ptn_selected.bind(slot_index))
		slot.add_child(ptn)
		ptn_selectors.append(ptn)
		_configure_option_button(ptn, 520)

		var program := OptionButton.new()
		program.clip_text = true
		program.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		program.custom_minimum_size.y = 36
		program.add_item(EMPTY_OPTION)
		program.disabled = true
		program.item_selected.connect(func(_index: int) -> void:
			_on_choice_selection_changed()
		)
		slot.add_child(program)
		program_selectors.append(program)
		program_options.append([])
		_configure_option_button(program)

	_update_program_locks()
	validation_label = Label.new()
	validation_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	validation_label.custom_minimum_size.y = 34
	validation_label.add_theme_font_size_override("font_size", 14)
	content.add_child(validation_label)
	return card


func _make_card() -> PanelContainer:
	var card := PanelContainer.new()
	card.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var style := _flat_style("#FFFBEB", "#92400E", 3)
	style.content_margin_left = 12
	style.content_margin_top = 10
	style.content_margin_right = 12
	style.content_margin_bottom = 10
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


func _portrait_frame_style() -> StyleBoxFlat:
	var accent := "#C2410C" if GameData.player_gender == "female" else "#92400E"
	var style := _flat_style("#F3E9CF", accent, 3)
	style.set_corner_radius_all(8)
	style.content_margin_left = 5
	style.content_margin_top = 5
	style.content_margin_right = 5
	style.content_margin_bottom = 5
	var accent_color := Color(accent)
	style.shadow_color = Color(accent_color.r, accent_color.g, accent_color.b, 0.16)
	style.shadow_size = 3
	style.shadow_offset = Vector2(0, 2)
	return style


func _update_portrait_frame() -> void:
	portrait_frame.add_theme_stylebox_override("panel", _portrait_frame_style())


func _apply_dark_font_colors(button: Button) -> void:
	button.add_theme_color_override("font_color", Color("#3E2723"))
	button.add_theme_color_override("font_hover_color", Color("#3E2723"))
	button.add_theme_color_override("font_pressed_color", Color("#3E2723"))
	button.add_theme_color_override("font_focus_color", Color("#3E2723"))
	button.add_theme_color_override("font_hover_pressed_color", Color("#3E2723"))


func _configure_option_button(option: OptionButton, popup_max_width: int = 500) -> void:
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
		popup.max_size = Vector2i(popup_max_width, 320)
		popup.add_theme_font_size_override("font_size", 15)
		popup.add_theme_constant_override("v_separation", 6)
		popup.add_theme_color_override("font_color", font_color)
		popup.add_theme_color_override("font_hover_color", font_color)
		popup.add_theme_color_override("font_pressed_color", font_color)
		popup.add_theme_color_override("font_focus_color", font_color)
		popup.add_theme_color_override("font_hover_pressed_color", font_color)
		popup.add_theme_color_override("font_disabled_color", Color("#9CA3AF"))
		popup.add_theme_stylebox_override("panel", _option_button_style(Color("#FDF6E3")))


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


func _on_ptn_selected(_selected_index: int, slot_index: int) -> void:
	_populate_program_options(slot_index)
	_on_choice_selection_changed()


func _populate_program_options(slot_index: int) -> void:
	var program_selector := program_selectors[slot_index]
	program_selector.clear()
	program_selector.add_item(EMPTY_OPTION)
	program_selector.select(0)

	var selected_ptn := _get_selected_ptn(slot_index)
	var programs: Array[Dictionary] = []
	if not selected_ptn.is_empty():
		programs = GameData.get_snbt_programs(str(selected_ptn.get("id", "")))
	program_options[slot_index] = programs

	for program in programs:
		var label := "%s (%s)" % [
			str(program.get("name", "")),
			str(program.get("degree", "")),
		]
		var passing_grade := int(program.get("passing_grade", 0))
		if passing_grade > 0:
			label += " - PG %d" % passing_grade
		program_selector.add_item(label)

	program_selector.disabled = programs.is_empty()


func _get_selected_ptn(slot_index: int) -> Dictionary:
	var ptn_index := ptn_selectors[slot_index].selected - 1
	if ptn_index < 0 or ptn_index >= ptn_options.size():
		return {}
	return ptn_options[ptn_index]


func _get_selected_program(slot_index: int) -> Dictionary:
	var program_index := program_selectors[slot_index].selected - 1
	if program_index < 0:
		return {}
	var programs: Array = program_options[slot_index]
	if program_index >= programs.size():
		return {}
	return programs[program_index]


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

			var other_program := _get_selected_program(other_index)
			if other_program.is_empty():
				continue
			other_filled_count += 1
			var other_tier := str(other_program.get("degree", ""))
			if other_tier == "S1":
				other_s1_count += 1
			elif other_tier == "D3":
				other_has_d3 = true

		var must_choose_d3 := other_filled_count == 3 and not other_has_d3
		var current_ptn_index := ptn_selectors[slot_index].selected
		var program_selector := program_selectors[slot_index]
		var programs: Array = program_options[slot_index]
		for item_index in range(1, program_selector.item_count):
			var program: Dictionary = programs[item_index - 1]
			var tier := str(program.get("degree", ""))
			var is_locked := (
				(other_s1_count >= 2 and tier == "S1")
				or (must_choose_d3 and tier != "D3")
			)

			if current_ptn_index > 0:
				for other_index in range(program_selectors.size()):
					if other_index == slot_index:
						continue
					var other_program := _get_selected_program(other_index)
					if (
						ptn_selectors[other_index].selected == current_ptn_index
						and not other_program.is_empty()
						and str(other_program.get("id", ""))
						== str(program.get("id", ""))
					):
						is_locked = true
						break
			program_selector.set_item_disabled(item_index, is_locked)


func _on_gender_selected(gender: String) -> void:
	for key in gender_buttons:
		gender_buttons[key].button_pressed = key == gender
	GameData.player_gender = "female" if gender == "Perempuan" else "male"
	var pas_foto_colors: Array[Color] = [
		Color("#C62828"),
		Color("#1565C0"),
	]
	portrait_backdrop.color = pas_foto_colors[randi_range(0, pas_foto_colors.size() - 1)]
	portrait_fallback.player_gender = GameData.player_gender
	portrait_fallback.queue_redraw()
	_update_portrait_frame()
	_refresh_portrait_preview()


func _refresh_portrait_preview() -> void:
	var portrait_path := (
		"res://assets/characters/mc_female.png"
		if GameData.player_gender == "female"
		else "res://assets/characters/mc_male.png"
	)
	if ResourceLoader.exists(portrait_path):
		var texture := load(portrait_path) as Texture2D
		if texture != null:
			portrait_texture.texture = texture
			portrait_texture.visible = true
			portrait_fallback.visible = false
			return
	portrait_texture.texture = null
	portrait_texture.visible = false
	portrait_fallback.visible = true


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
		var ptn := _get_selected_ptn(i)
		var program := _get_selected_program(i)
		var ptn_filled := ptn_index > 0 and not ptn.is_empty()
		var program_filled := program_index > 0 and not program.is_empty()
		if ptn_filled != program_filled:
			incomplete_slot = i + 1
			continue
		if not ptn_filled:
			seen_empty = true
			continue
		if seen_empty:
			gap_found = true

		var university := str(ptn.get("name", ""))
		var program_name := str(program.get("name", ""))
		var combination := "%s|%s" % [
			str(ptn.get("id", university)),
			str(program.get("id", program_name)),
		]
		if combinations.has(combination):
			duplicate_found = true
		combinations[combination] = true

		choices.append({
			"rank": i + 1,
			"ptn": university,
			"ptn_id": str(ptn.get("id", "")),
			"prodi": program_name,
			"prodi_id": str(program.get("id", "")),
			"kode": str(program.get("kode", "")),
			"jenjang": str(program.get("jenjang", program.get("degree", ""))),
			"degree": str(program.get("degree", "")),
			"passing_grade": int(program.get("passing_grade", 0)),
		})

		match str(program.get("degree", "")):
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
	GameData.player_gender = "female" if gender_buttons["Perempuan"].button_pressed else "male"
	GameData.origin_id = origin["id"]
	GameData.origin_title = origin["title"]
	GameData.selected_majors = locked_choices
	GameData.apply_origin_bonus(origin["id"])
	get_tree().change_scene_to_file("res://main.tscn")
