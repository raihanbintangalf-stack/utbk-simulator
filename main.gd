extends Control

class ActionPlaceholderIcon extends Control:
	var icon_kind: String = ""

	func _draw() -> void:
		var ink := Color("#5A321E")
		var accent := Color("#D6A53B")
		draw_circle(Vector2(22, 22), 21, Color("#FDE68A"))
		draw_circle(Vector2(22, 22), 21, Color("#92400E"), false, 1.5)

		match icon_kind:
			"book":
				draw_colored_polygon(PackedVector2Array([
					Vector2(9, 12), Vector2(20, 14), Vector2(20, 33), Vector2(9, 30)
				]), Color("#FFFBEB"))
				draw_colored_polygon(PackedVector2Array([
					Vector2(24, 14), Vector2(35, 12), Vector2(35, 30), Vector2(24, 33)
				]), Color("#FFF4D6"))
				draw_line(Vector2(22, 14), Vector2(22, 34), ink, 2.0)
				draw_line(Vector2(11, 17), Vector2(18, 19), accent, 1.5)
				draw_line(Vector2(26, 19), Vector2(33, 17), accent, 1.5)
			"muscle":
				draw_line(Vector2(14, 22), Vector2(30, 22), ink, 4.0)
				draw_line(Vector2(11, 16), Vector2(11, 28), accent, 4.0)
				draw_line(Vector2(15, 17), Vector2(15, 27), ink, 3.0)
				draw_line(Vector2(29, 17), Vector2(29, 27), ink, 3.0)
				draw_line(Vector2(33, 16), Vector2(33, 28), accent, 4.0)
			"coin":
				draw_circle(Vector2(22, 22), 12, accent)
				draw_circle(Vector2(22, 22), 9, Color("#FDE68A"), false, 1.5)
				draw_string(get_theme_default_font(), Vector2(17, 28), "$", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, ink)
			"sleep":
				draw_string(get_theme_default_font(), Vector2(8, 27), "Z", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, ink)
				draw_string(get_theme_default_font(), Vector2(23, 18), "z", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, ink)
				draw_string(get_theme_default_font(), Vector2(30, 13), "z", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, ink)
			"cafe":
				draw_rect(Rect2(12, 17, 18, 15), Color("#FFFBEB"))
				draw_arc(Vector2(30, 23), 5, -PI / 2.0, PI / 2.0, 12, ink, 2.0)
				draw_line(Vector2(11, 34), Vector2(34, 34), ink, 2.0)
				draw_line(Vector2(17, 13), Vector2(17, 10), accent, 2.0)
				draw_line(Vector2(23, 13), Vector2(23, 9), accent, 2.0)
			"chat":
				draw_colored_polygon(PackedVector2Array([
					Vector2(10, 12), Vector2(34, 12), Vector2(34, 28),
					Vector2(23, 28), Vector2(16, 34), Vector2(17, 28), Vector2(10, 28)
				]), Color("#FFFBEB"))
				draw_polyline(PackedVector2Array([
					Vector2(10, 12), Vector2(34, 12), Vector2(34, 28),
					Vector2(23, 28), Vector2(16, 34), Vector2(17, 28),
					Vector2(10, 28), Vector2(10, 12)
				]), ink, 1.8)
				draw_circle(Vector2(17, 20), 1.5, accent)
				draw_circle(Vector2(22, 20), 1.5, accent)
				draw_circle(Vector2(27, 20), 1.5, accent)


class StudentPortraitFallback extends Control:
	var player_gender: String = "male"

	func _draw() -> void:
		var width := size.x
		var height := size.y
		var center_x := width * 0.5
		draw_circle(Vector2(center_x, height * 0.5), minf(width, height) * 0.48, Color("#F3E9CF"))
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


const GYM_MEMBERSHIP_OPTIONS: Array[Dictionary] = [
	{
		"id": "majapahit",
		"duration_days": 14,
		"cost": 100000,
		"title": "Gym Majapahit — Reguler",
		"pros": [
			"Biaya stamina olahraga di Gym 20% lebih hemat",
			"Harga terjangkau untuk pelajar.",
		],
		"cons": [
			"Alat terbatas",
			"pemulihan stres sedikit lebih lambat.",
		],
	},
	{
		"id": "premium",
		"duration_days": 14,
		"cost": 280000,
		"title": "Gym Premium — Eksklusif",
		"pros": [
			"Biaya stamina olahraga 35% lebih hemat",
			"Pemulihan stres lebih cepat & bonus Fokus setelah latihan.",
		],
		"cons": ["Biaya langganan cukup mahal."],
	},
]

const EXERCISE_STAMINA_COST_MULTIPLIER: float = 2.0
const WORK_STAMINA_COST_MULTIPLIER: float = 2.0
const BASE_EXERCISE_STAMINA_COST: int = 10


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

const DAYTIME_STORY_EVENTS: Dictionary = {
	10: "Teman sekelas berbagi rangkuman singkat sebelum bel istirahat.",
	15: "Seorang adik kelas bertanya arah ke tempat bimbel dan mengucapkan terima kasih.",
	18: "Langit sore berwarna jingga; kamu mengingat alasan mulai berjuang untuk UTBK.",
}

const STORY_EVENT_BACKGROUND_PATHS: Dictionary = {
	"home_dining_night": "res://assets/backgrounds/ruang_makan_malam.jpeg",
}

const STORY_EVENT_BACKGROUND_FALLBACK_PATHS: Dictionary = {
	"home_dining_night": "res://assets/backgrounds/Ruang_Makan_Malam.svg",
}

const BIMBEL_PROVIDER_ASSETS: Dictionary = {
	"ruang_belajar": {
		"logo": "res://assets/logo/logo_RuangBelajar.png",
		"day_background": "res://assets/backgrounds/kelas_bimbel_ruangkelas.jpeg",
		"night_background": "res://assets/backgrounds/kelas_bimbel_ruangkelas_malam.jpeg",
	},
	"ganesha_pro": {
		"logo": "res://assets/logo/logo_ganeshapro.png",
		"day_background": "res://assets/backgrounds/kelas_bimbel_ganeshapro.jpeg",
		"night_background": "res://assets/backgrounds/kelas_bimbel_ganeshapro_malam.jpeg",
	},
	"intensif": {
		"logo": "res://assets/logo/logo_IntenSif.png",
		"day_background": "res://assets/backgrounds/kelas_bimbel_IntenSif.jpeg",
		"night_background": "res://assets/backgrounds/kelas_bimbel_IntenSif_malam.jpeg",
	},
}

const MC_EXPRESSION_TEXTURE_PATHS: Dictionary = {
	"male": {
		"normal": "res://assets/characters/mc_male.png",
		"happy": "res://assets/characters/mc_male_happy.png",
		"focused": "res://assets/characters/mc_male_focused.png",
		"tired": "res://assets/characters/mc_male_tired.png",
		"stressed": "res://assets/characters/mc_male_stressed.png",
	},
	"female": {
		"normal": "res://assets/characters/mc_female.png",
		"happy": "res://assets/characters/mc_female_happy.png",
		"focused": "res://assets/characters/mc_female_focused.png",
		"tired": "res://assets/characters/mc_female_tired.png",
		"stressed": "res://assets/characters/mc_female_stressed.png",
	},
}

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
var score_label: Button
var news_label: Label
var news_clip_container: Control
var breaking_news_queue: Array[String] = []
var stage_container: Control
var location_background_rect: TextureRect
var location_background_scrim: ColorRect
var action_buttons: Array[Button] = []
var modal_overlay: Control
var sleep_transition_overlay: ColorRect
var sleep_transition_title: Label
var sleep_transition_subtitle: Label
var phone_button: Button
var phone_overlay: Control
var phone_app_container: VBoxContainer
var phone_status_time_label: Label
var phone_current_app: String = "home"
var _sleep_transition_active: bool = false
var current_location: String = "kelas"
var player_portrait: Control
var player_portrait_texture: TextureRect
var _portrait_base_y: float = 0.0
var _portrait_time: float = 0.0
var _mc_study_session_active: bool = false
var awaiting_after_school_choice: bool = false
var afternoon_destination: String = ""
var bimbel_visit_count: int = 0
var _current_action_draw: Array = []
var _game_over: bool = false
var _marquee_needs_reset: bool = false
var story_dialog_ui: Node
var _story_lock_active: bool = false
var _story_event_check_pending: bool = false
var _story_event_check_include_daytime: bool = false
var _story_focus_snapshot: Array[Dictionary] = []
var _story_action_visibility: Array[bool] = []
var _story_focus_active: bool = false
var _story_background_snapshot: Dictionary = {}
var _story_background_active: bool = false
var _story_background_warning_logged: Dictionary = {}


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	randomize()
	AudioManager.play_bgm("res://assets/audio/bgm/bgm_pagi.mp3")
	_build_ui()
	_setup_story_dialog_ui()
	_update_ui()
	if GameData.current_day == 1:
		call_deferred("_start_day_one_prologue")


func _setup_story_dialog_ui() -> void:
	story_dialog_ui = preload("res://story_dialog_ui.tscn").instantiate()
	var dialog_control := story_dialog_ui as Control
	if dialog_control != null:
		dialog_control.z_index = 100
		dialog_control.mouse_filter = Control.MOUSE_FILTER_STOP
	story_dialog_ui.connect(
		"event_finished", Callable(self, "_on_story_event_finished")
	)
	add_child(story_dialog_ui)


func _on_story_event_finished(_event_id: String) -> void:
	_restore_story_focus()
	_restore_story_background()
	var should_check_pending := _story_event_check_pending
	var include_daytime := _story_event_check_include_daytime
	_story_event_check_pending = false
	_story_event_check_include_daytime = false
	_story_lock_active = false
	if should_check_pending:
		_maybe_trigger_story_event(include_daytime)
		if _story_lock_active:
			return
	_refresh_ui()


func _enter_story_focus() -> void:
	_story_lock_active = true
	if _story_focus_active:
		return
	_story_focus_active = true
	_story_focus_snapshot.clear()
	_story_action_visibility.clear()
	_hide_control_for_story(stage_container)
	_hide_control_for_story(player_portrait)

	if is_instance_valid(stage_container):
		for node in stage_container.find_children("*", "Button", true, false):
			if not is_instance_valid(node):
				continue
			var control := node as Control
			if control != null:
				_story_action_visibility.append(control.visible)
				control.visible = false

	_hide_control_for_story(phone_button)
	_hide_control_for_story(phone_overlay)
	_hide_control_for_story(modal_overlay)
	_hide_control_for_story(sleep_transition_overlay)


func _hide_control_for_story(node: Variant) -> void:
	if not is_instance_valid(node):
		return
	var control := node as Control
	if control == null:
		return
	for snapshot in _story_focus_snapshot:
		if _get_story_snapshot_control(snapshot) == control:
			return
	_story_focus_snapshot.append({
		"control_ref": weakref(control),
		"visible": control.visible,
	})
	control.visible = false


func _get_story_snapshot_control(snapshot: Dictionary) -> Control:
	var control_ref: WeakRef = snapshot.get("control_ref")
	if control_ref == null:
		return null
	var node: Variant = control_ref.get_ref()
	if not is_instance_valid(node):
		return null
	return node as Control


func _apply_story_event_background(event_data: Dictionary) -> void:
	var background_key := str(event_data.get("background_key", "")).strip_edges()
	if background_key.is_empty() or _story_background_active:
		return
	if not STORY_EVENT_BACKGROUND_PATHS.has(background_key):
		push_warning("Unmapped story event background key '%s'." % background_key)
		return
	if (
		not is_instance_valid(location_background_rect)
		or not is_instance_valid(location_background_scrim)
	):
		push_warning("Story event background controls are unavailable.")
		return

	var texture_path := str(STORY_EVENT_BACKGROUND_PATHS[background_key])
	var event_texture: Texture2D = null
	if ResourceLoader.exists(texture_path):
		event_texture = load(texture_path) as Texture2D

	var fallback_path := str(
		STORY_EVENT_BACKGROUND_FALLBACK_PATHS.get(background_key, "")
	)
	var used_fallback := false
	if event_texture == null and not fallback_path.is_empty():
		used_fallback = true
		if ResourceLoader.exists(fallback_path):
			event_texture = load(fallback_path) as Texture2D

	if event_texture == null or used_fallback:
		if not _story_background_warning_logged.has(background_key):
			_story_background_warning_logged[background_key] = true
			var warning_detail := (
				"using fallback '%s'" % fallback_path
				if event_texture != null
				else "no usable fallback was found at '%s'" % fallback_path
			)
			push_warning(
				"Story event background '%s' is unavailable at '%s'; %s."
				% [background_key, texture_path, warning_detail]
			)
	if event_texture == null:
		return

	_story_background_snapshot = {
		"texture": location_background_rect.texture,
		"visible": location_background_rect.visible,
		"scrim_color": location_background_scrim.color,
		"scrim_visible": location_background_scrim.visible,
	}
	_story_background_active = true
	location_background_rect.texture = event_texture
	location_background_rect.visible = true
	location_background_scrim.color = Color("#2D1B14", 0.12)
	location_background_scrim.visible = true


func _restore_story_background() -> void:
	if not _story_background_active:
		return

	var snapshot := _story_background_snapshot
	_story_background_snapshot = {}
	_story_background_active = false
	if is_instance_valid(location_background_rect):
		location_background_rect.texture = snapshot.get("texture") as Texture2D
		location_background_rect.visible = bool(snapshot.get("visible", false))
	if is_instance_valid(location_background_scrim):
		location_background_scrim.color = snapshot.get(
			"scrim_color",
			Color(0.0, 0.0, 0.0, 0.0)
		)
		location_background_scrim.visible = bool(snapshot.get("scrim_visible", false))


func _restore_story_focus() -> void:
	var snapshots := _story_focus_snapshot.duplicate()
	_story_focus_snapshot.clear()
	var action_visibility := _story_action_visibility.duplicate()
	_story_action_visibility.clear()
	_story_focus_active = false

	for snapshot in snapshots:
		var control := _get_story_snapshot_control(snapshot)
		if is_instance_valid(control):
			control.visible = bool(snapshot.get("visible", true))

	if not is_instance_valid(stage_container):
		return
	var buttons := stage_container.find_children("*", "Button", true, false)
	for index in range(buttons.size()):
		var node: Variant = buttons[index]
		if not is_instance_valid(node):
			continue
		var control := node as Control
		if control == null:
			continue
		control.visible = (
			bool(action_visibility[index])
			if index < action_visibility.size()
			else true
		)


func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#FDF6E3")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	location_background_rect = TextureRect.new()
	location_background_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	location_background_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	location_background_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	location_background_rect.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	location_background_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	location_background_rect.visible = false
	add_child(location_background_rect)

	location_background_scrim = ColorRect.new()
	location_background_scrim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	location_background_scrim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	location_background_scrim.visible = false
	add_child(location_background_scrim)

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
	_build_sleep_transition_overlay()
	_build_phone_button()


func _build_sleep_transition_overlay() -> void:
	var overlay_layer := CanvasLayer.new()
	overlay_layer.layer = 100
	add_child(overlay_layer)

	sleep_transition_overlay = ColorRect.new()
	sleep_transition_overlay.color = Color(0.03, 0.02, 0.02, 0.0)
	sleep_transition_overlay.z_index = 100
	sleep_transition_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	sleep_transition_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sleep_transition_overlay.visible = false
	overlay_layer.add_child(sleep_transition_overlay)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sleep_transition_overlay.add_child(center)

	var message := VBoxContainer.new()
	message.alignment = BoxContainer.ALIGNMENT_CENTER
	message.add_theme_constant_override("separation", 8)
	message.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.add_child(message)

	sleep_transition_title = Label.new()
	sleep_transition_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sleep_transition_title.add_theme_font_size_override("font_size", 48)
	sleep_transition_title.add_theme_font_override("font", _make_bold_ui_font())
	sleep_transition_title.add_theme_color_override("font_color", Color("#FDF6E3"))
	sleep_transition_title.modulate.a = 0.0
	sleep_transition_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	message.add_child(sleep_transition_title)

	sleep_transition_subtitle = Label.new()
	sleep_transition_subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sleep_transition_subtitle.add_theme_font_size_override("font_size", 20)
	sleep_transition_subtitle.add_theme_color_override("font_color", Color("#FDE68A"))
	sleep_transition_subtitle.modulate.a = 0.0
	sleep_transition_subtitle.mouse_filter = Control.MOUSE_FILTER_IGNORE
	message.add_child(sleep_transition_subtitle)


func _build_phone_button() -> void:
	phone_button = Button.new()
	phone_button.text = ""
	phone_button.tooltip_text = "Buka smartphone"
	phone_button.position = Vector2(20, 150)
	phone_button.size = Vector2(56, 56)
	phone_button.custom_minimum_size = Vector2(56, 56)
	phone_button.z_index = 10
	phone_button.expand_icon = true
	phone_button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	phone_button.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var phone_logo_path := "res://assets/ui/logo_hp.png"
	if ResourceLoader.exists(phone_logo_path):
		var phone_logo := load(phone_logo_path) as Texture2D
		if phone_logo == null:
			push_warning("Phone button logo could not be loaded: %s" % phone_logo_path)
		else:
			phone_button.icon = phone_logo
	else:
		push_warning("Phone button logo is unavailable: %s" % phone_logo_path)
	phone_button.add_theme_color_override("font_color", Color("#FDF6E3"))
	phone_button.add_theme_color_override("font_hover_color", Color("#FDF6E3"))
	phone_button.add_theme_color_override("font_pressed_color", Color("#FDF6E3"))
	phone_button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#2D1B14"), Color("#C2410C"), 2, 8, 5)
	)
	phone_button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#4A2A20"), Color("#C2410C"), 2, 8, 5)
	)
	phone_button.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#1C100C"), Color("#92400E"), 2, 8, 5)
	)
	phone_button.pressed.connect(_toggle_phone)
	add_child(phone_button)


func _toggle_phone() -> void:
	if is_instance_valid(phone_overlay):
		_close_phone()
		return
	phone_current_app = "home"
	_create_phone_overlay()


func _create_phone_overlay() -> void:
	phone_overlay = Control.new()
	phone_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	phone_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	phone_overlay.z_index = 30
	add_child(phone_overlay)

	var backdrop := ColorRect.new()
	backdrop.color = Color(0.08, 0.045, 0.03, 0.72)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	phone_overlay.add_child(backdrop)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	phone_overlay.add_child(center)

	var phone_frame_path := "res://assets/ui/layout_HP_2.png"
	var phone_frame_texture: Texture2D
	var dark_phone_frame := false
	if ResourceLoader.exists(phone_frame_path):
		phone_frame_texture = load(phone_frame_path) as Texture2D
		dark_phone_frame = phone_frame_texture != null
	if phone_frame_texture == null:
		push_warning(
			"Phone frame image is unavailable: %s. Falling back to layout_HP.png."
			% phone_frame_path
		)
		phone_frame_path = "res://assets/ui/layout_HP.png"
		if ResourceLoader.exists(phone_frame_path):
			phone_frame_texture = load(phone_frame_path) as Texture2D
	if phone_frame_texture == null:
		push_warning("No smartphone frame image could be loaded.")

	var phone_frame_height := 710.0
	var phone_ui_scale := phone_frame_height / 650.0
	var phone_frame_size := Vector2(548, 735)
	if phone_frame_texture != null:
		phone_frame_size = Vector2(phone_frame_texture.get_size())
	var phone_shell_size := Vector2(
		phone_frame_size.x * phone_frame_height / phone_frame_size.y,
		phone_frame_height
	)
	var phone_shell := Control.new()
	phone_shell.custom_minimum_size = phone_shell_size
	phone_shell.clip_contents = true
	center.add_child(phone_shell)

	var screen := PanelContainer.new()
	screen.set_anchors_preset(Control.PRESET_TOP_LEFT)
	screen.position = Vector2(45, 35)
	screen.size = Vector2(325, 660)
	screen.z_index = 1
	screen.custom_minimum_size = Vector2.ZERO
	screen.mouse_filter = Control.MOUSE_FILTER_STOP
	screen.clip_contents = true
	var screen_style := _panel_style(
		Color("#121214"), Color("#121214"), 0, roundi(28 * phone_ui_scale), 0
	)
	screen_style.content_margin_left = 19 * phone_ui_scale
	screen_style.content_margin_top = 10 * phone_ui_scale
	screen_style.content_margin_right = 19 * phone_ui_scale
	screen_style.content_margin_bottom = 6 * phone_ui_scale
	screen.add_theme_stylebox_override("panel", screen_style)
	phone_shell.add_child(screen)

	var screen_content := VBoxContainer.new()
	screen_content.add_theme_constant_override(
		"separation", roundi(5 * phone_ui_scale)
	)
	screen.add_child(screen_content)

	phone_app_container = VBoxContainer.new()
	phone_app_container.size_flags_vertical = Control.SIZE_EXPAND_FILL
	phone_app_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	phone_app_container.add_theme_constant_override(
		"separation", roundi(6 * phone_ui_scale)
	)
	screen_content.add_child(phone_app_container)

	var navigation_bar := HBoxContainer.new()
	navigation_bar.custom_minimum_size.y = 26 * phone_ui_scale
	navigation_bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	navigation_bar.size_flags_vertical = Control.SIZE_SHRINK_END
	navigation_bar.alignment = BoxContainer.ALIGNMENT_CENTER
	navigation_bar.add_theme_constant_override(
		"separation", roundi(22 * phone_ui_scale)
	)
	screen_content.add_child(navigation_bar)
	for nav_item in [
		{"text": "III", "tooltip": "Terbaru", "method": "_open_phone_app_home"},
		{"text": "O", "tooltip": "Home", "method": "_handle_phone_home_or_close"},
		{"text": "<", "tooltip": "Back", "method": "_handle_phone_home_or_close"},
	]:
		var nav_button := Button.new()
		nav_button.text = str(nav_item["text"])
		nav_button.tooltip_text = str(nav_item["tooltip"])
		nav_button.flat = true
		nav_button.custom_minimum_size = Vector2(36, 24) * phone_ui_scale
		nav_button.add_theme_font_size_override(
			"font_size", roundi(14 * phone_ui_scale)
		)
		nav_button.add_theme_color_override("font_color", Color("#E4E4E7"))
		nav_button.add_theme_color_override("font_hover_color", Color("#FFFFFF"))
		nav_button.add_theme_color_override("font_pressed_color", Color("#A1A1AA"))
		nav_button.pressed.connect(
			Callable(self, str(nav_item["method"]))
		)
		navigation_bar.add_child(nav_button)

	var phone_frame := TextureRect.new()
	phone_frame.set_anchors_preset(Control.PRESET_TOP_LEFT)
	phone_frame.position = Vector2(-50, -42)
	phone_frame.size = Vector2(514, 818)
	phone_frame.texture = phone_frame_texture
	phone_frame.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	phone_frame.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	phone_frame.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	phone_frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	phone_frame.z_index = 0
	if phone_frame.texture == null:
		push_warning("No smartphone frame image could be loaded.")
	else:
		var frame_shader := Shader.new()
		if dark_phone_frame:
			frame_shader.code = """
				shader_type canvas_item;

				void fragment() {
					vec4 frame_color = texture(TEXTURE, UV) * COLOR;
					float inside_screen_x = step(0.24, UV.x) * (1.0 - step(0.86, UV.x));
					float inside_screen_y = step(0.11, UV.y) * (1.0 - step(0.93, UV.y));
					float darkest_channel = max(frame_color.r, max(frame_color.g, frame_color.b));
					float screen_mask = 1.0 - smoothstep(0.09, 0.22, darkest_channel);
					frame_color.a *= 1.0 - inside_screen_x * inside_screen_y * screen_mask;
					COLOR = frame_color;
				}
			"""
		else:
			frame_shader.code = """
				shader_type canvas_item;

				void fragment() {
					vec4 frame_color = texture(TEXTURE, UV) * COLOR;
					float white_level = min(frame_color.r, min(frame_color.g, frame_color.b));
					float screen_mask = smoothstep(0.88, 0.98, white_level);
					frame_color.a *= 1.0 - screen_mask;
					COLOR = frame_color;
				}
			"""
		var frame_material := ShaderMaterial.new()
		frame_material.shader = frame_shader
		phone_frame.material = frame_material
	phone_shell.add_child(phone_frame)
	var status_mask := ColorRect.new()
	status_mask.position = Vector2(99, 4)
	status_mask.size = Vector2(27, 19)
	status_mask.color = Color("#09090B")
	status_mask.z_index = 2
	status_mask.mouse_filter = Control.MOUSE_FILTER_IGNORE
	phone_shell.add_child(status_mask)
	phone_status_time_label = Label.new()
	phone_status_time_label.position = Vector2(-29, 8)
	phone_status_time_label.size = Vector2(38, 28)
	phone_status_time_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	phone_status_time_label.add_theme_font_size_override(
		"font_size", roundi(11 * phone_ui_scale)
	)
	phone_status_time_label.add_theme_font_override("font", _make_bold_ui_font())
	phone_status_time_label.add_theme_color_override("font_color", Color("#F4F4F5"))
	phone_status_time_label.z_index = 1
	phone_status_time_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	status_mask.add_child(phone_status_time_label)
	_update_phone_status()
	_render_phone_app()


func _close_phone() -> void:
	if is_instance_valid(phone_overlay):
		phone_overlay.queue_free()
	phone_overlay = null
	phone_app_container = null
	phone_status_time_label = null
	phone_current_app = "home"


func _get_phone_countdown() -> int:
	return maxi(0, GameData.max_days - GameData.current_day + 1)


func _update_phone_status() -> void:
	if (
		not is_instance_valid(phone_overlay)
		or not is_instance_valid(phone_status_time_label)
	):
		return
	phone_status_time_label.text = GameData.get_time_string().replace(" WIB", "")


func _render_phone_app() -> void:
	if not is_instance_valid(phone_app_container):
		return
	for child in phone_app_container.get_children():
		phone_app_container.remove_child(child)
		child.queue_free()
	phone_app_container.alignment = BoxContainer.ALIGNMENT_BEGIN
	match phone_current_app:
		"bimbel":
			_render_phone_bimbel()
		"gym":
			_render_phone_gym()
		"kalender":
			_render_phone_calendar()
		_:
			_render_phone_home()


func _render_phone_home() -> void:
	phone_app_container.alignment = BoxContainer.ALIGNMENT_CENTER
	var heading := _phone_label("Aplikasi", 19, Color("#F4F4F5"), true)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	phone_app_container.add_child(heading)
	var subtitle := _phone_label(
		"Kelola kegiatan dan langgananmu.", 12, Color("#A1A1AA")
	)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	phone_app_container.add_child(subtitle)

	var app_row := HBoxContainer.new()
	app_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	app_row.alignment = BoxContainer.ALIGNMENT_BEGIN
	app_row.add_theme_constant_override("separation", 8)
	phone_app_container.add_child(app_row)
	_add_phone_app_icon(app_row, "B", "Bimbel", "#C2410C", "bimbel")
	_add_phone_app_icon(app_row, "G", "Gym", "#D97706", "gym")
	_add_phone_app_icon(app_row, "K", "Kalender", "#15803D", "kalender")


func _add_phone_app_icon(
	row: HBoxContainer,
	letter: String,
	title: String,
	accent: String,
	app_id: String
) -> void:
	var button := Button.new()
	button.custom_minimum_size = Vector2(0, 104)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_stretch_ratio = 1.0
	button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#222226"), Color("#3A3A40"), 1, 12, 4)
	)
	button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#27272A"), Color(accent), 2, 12, 4)
	)
	button.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#3A3A40"), Color(accent), 2, 12, 4)
	)
	button.pressed.connect(Callable(self, "_open_phone_app").bind(app_id))
	row.add_child(button)

	var content := VBoxContainer.new()
	content.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 5)
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.add_child(content)
	var icon_center := CenterContainer.new()
	icon_center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(icon_center)
	var icon := PanelContainer.new()
	icon.custom_minimum_size = Vector2(48, 48)
	icon.add_theme_stylebox_override(
		"panel", _panel_style(Color(accent), Color(accent), 1, 24, 2)
	)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon_center.add_child(icon)
	var icon_label := _phone_label(letter, 20, Color("#FDF6E3"), true)
	icon_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	icon_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	icon.add_child(icon_label)
	var title_label := _phone_label(title, 11, Color("#F4F4F5"), true)
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(title_label)


func _open_phone_app(app_id: String) -> void:
	if app_id not in ["bimbel", "gym", "kalender"]:
		return
	phone_current_app = app_id
	_render_phone_app()


func _add_phone_app_header(title: String) -> void:
	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 7)
	phone_app_container.add_child(header)
	var back_button := Button.new()
	back_button.text = "< Home"
	back_button.custom_minimum_size = Vector2(88, 36)
	back_button.add_theme_font_size_override("font_size", 14)
	back_button.add_theme_color_override("font_color", Color("#F4F4F5"))
	back_button.add_theme_color_override("font_hover_color", Color("#F4F4F5"))
	back_button.add_theme_color_override("font_pressed_color", Color("#F4F4F5"))
	back_button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#222226"), Color("#3A3A40"), 1, 7, 6)
	)
	back_button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#27272A"), Color("#C2410C"), 1, 7, 6)
	)
	back_button.pressed.connect(Callable(self, "_open_phone_app_home"))
	header.add_child(back_button)
	var title_label := _phone_label(title, 23, Color("#F4F4F5"), true)
	title_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	header.add_child(title_label)


func _open_phone_app_home() -> void:
	phone_current_app = "home"
	_render_phone_app()


func _handle_phone_home_or_close() -> void:
	if phone_current_app == "home":
		_close_phone()
		return
	_open_phone_app_home()


func _phone_scroll_body() -> VBoxContainer:
	var scroll := ScrollContainer.new()
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	phone_app_container.add_child(scroll)
	var body := VBoxContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 14)
	scroll.add_child(body)
	return body


func _render_phone_bimbel() -> void:
	_add_phone_app_header("Bimbel")
	var body := _phone_scroll_body()
	for package_id in ["ruangbelajar", "ganeshapro", "intensif"]:
		var option: Dictionary = GameData.BIMBEL_OPTIONS[package_id]
		_add_phone_bimbel_card(body, package_id, option)


func _add_phone_bimbel_card(
	parent: VBoxContainer, package_id: String, option: Dictionary
) -> void:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel", _panel_style(Color("#222226"), Color("#3A3A40"), 1, 9, 13)
	)
	parent.add_child(card)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 5)
	card.add_child(content)
	var title_row := HBoxContainer.new()
	title_row.add_theme_constant_override("separation", 6)
	content.add_child(title_row)
	var title := _phone_label(
		str(option["name"]), 18, Color("#F4F4F5"), true
	)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title_row.add_child(title)
	var active_option := GameData.get_active_bimbel_option()
	if (
		not active_option.is_empty()
		and str(active_option.get("name", "")) == str(option.get("name", ""))
	):
		var active_badge := _phone_label(
			"AKTIF %dH" % GameData.bimbel_days_left, 11, Color("#4ADE80"), true
		)
		title_row.add_child(active_badge)

	var cost_line := _phone_label(
		"Rp %s  •  %d hari" % [
			_format_money(int(option["cost"])),
			int(option["duration_days"]),
		],
		14,
		Color("#A1A1AA")
	)
	content.add_child(cost_line)
	var pros: Array = option.get("pros", [])
	var cons: Array = option.get("cons", [])
	var pros_text := PackedStringArray()
	var cons_text := PackedStringArray()
	for pro in pros:
		pros_text.append(str(pro))
	for con in cons:
		cons_text.append(str(con))
	var pros_label := _phone_label(
		"+ %s" % "; ".join(pros_text), 13, Color("#4ADE80")
	)
	pros_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	pros_label.add_theme_constant_override("line_spacing", 3)
	content.add_child(pros_label)
	var cons_label := _phone_label(
		"− %s" % "; ".join(cons_text), 13, Color("#F87171")
	)
	cons_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	cons_label.add_theme_constant_override("line_spacing", 3)
	content.add_child(cons_label)
	var purchase_text := "Ganti Paket" if GameData.active_bimbel_id != "" else "Daftar"
	var buy_button := _make_phone_action_button(
		purchase_text,
		Callable(self, "_purchase_bimbel").bind(package_id),
		GameData.uang_saku < int(option["cost"])
	)
	buy_button.custom_minimum_size.y = 38
	content.add_child(buy_button)


func _render_phone_gym() -> void:
	_add_phone_app_header("Gym")
	var body := _phone_scroll_body()
	var membership_summary := "Belum ada membership aktif."
	if GameData.gym_membership_days_left > 0:
		var active_tier_name := "Membership Gym"
		for option in GYM_MEMBERSHIP_OPTIONS:
			if str(option["id"]) == GameData.gym_membership_tier:
				active_tier_name = str(option["title"])
				break
		membership_summary = "%s • %d hari tersisa" % [
			active_tier_name,
			GameData.gym_membership_days_left,
		]
	var summary := _phone_label(membership_summary, 14, Color("#A1A1AA"))
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.add_child(summary)
	for pass_option in GYM_MEMBERSHIP_OPTIONS:
		_add_phone_gym_card(body, pass_option)


func _add_phone_gym_card(parent: VBoxContainer, pass_option: Dictionary) -> void:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel", _panel_style(Color("#222226"), Color("#3A3A40"), 1, 9, 13)
	)
	parent.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 5)
	card.add_child(content)
	var title := _phone_label(
		str(pass_option["title"]), 18, Color("#F4F4F5"), true
	)
	content.add_child(title)
	var price := _phone_label(
		"Rp %s  •  %d hari" % [
			_format_money(int(pass_option["cost"])),
			int(pass_option["duration_days"]),
		],
		14,
		Color("#A1A1AA")
	)
	price.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(price)
	var pros_text := PackedStringArray()
	var cons_text := PackedStringArray()
	for pro in pass_option["pros"]:
		pros_text.append(str(pro))
	for con in pass_option["cons"]:
		cons_text.append(str(con))
	var pros_label := _phone_label(
		"+ %s" % "; ".join(pros_text), 13, Color("#4ADE80")
	)
	pros_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	pros_label.add_theme_constant_override("line_spacing", 3)
	content.add_child(pros_label)
	var cons_label := _phone_label(
		"- %s" % "; ".join(cons_text), 13, Color("#F87171")
	)
	cons_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	cons_label.add_theme_constant_override("line_spacing", 3)
	content.add_child(cons_label)
	var buy_button := _make_phone_action_button(
		"Daftar",
		Callable(self, "_purchase_gym_membership").bind(str(pass_option["id"])),
		GameData.uang_saku < int(pass_option["cost"])
	)
	buy_button.custom_minimum_size.y = 38
	content.add_child(buy_button)


func _render_phone_calendar() -> void:
	_add_phone_app_header("Kalender")
	var body := _phone_scroll_body()
	var heading := _phone_label(
		"HARI %d  •  H-%d" % [GameData.current_day, _get_phone_countdown()],
		20,
		Color("#F4F4F5"),
		true
	)
	body.add_child(heading)
	var clock := _phone_label(
		"Waktu sekarang: %s" % GameData.get_time_string(),
		14,
		Color("#A1A1AA")
	)
	body.add_child(clock)
	var active_option := GameData.get_active_bimbel_option()
	var bimbel_status := "Tidak aktif"
	if not active_option.is_empty():
		bimbel_status = "%s • %d hari tersisa" % [
			str(active_option["name"]),
			GameData.bimbel_days_left,
		]
	_add_phone_status_card(body, "BIMBEL", bimbel_status)
	var gym_status := "Tidak aktif"
	if GameData.gym_membership_days_left > 0:
		gym_status = "%d hari tersisa" % GameData.gym_membership_days_left
	_add_phone_status_card(body, "GYM", gym_status)


func _add_phone_status_card(
	parent: VBoxContainer, heading: String, status: String
) -> void:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel", _panel_style(Color("#222226"), Color("#3A3A40"), 1, 9, 13)
	)
	parent.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 6)
	card.add_child(content)
	content.add_child(_phone_label(heading, 13, Color("#EA580C"), true))
	var status_label := _phone_label(status, 15, Color("#F4F4F5"))
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(status_label)


func _phone_label(
	text: String, font_size: int, color: Color, bold: bool = false
) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	if bold:
		label.add_theme_font_override("font", _make_bold_ui_font())
	return label


func _make_phone_action_button(
	button_text: String, callback: Callable, disabled: bool
) -> Button:
	var button := Button.new()
	button.text = button_text
	button.disabled = disabled
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 14)
	button.add_theme_font_override("font", _make_bold_ui_font())
	button.add_theme_color_override("font_color", Color("#FDF6E3"))
	button.add_theme_color_override("font_hover_color", Color("#FDF6E3"))
	button.add_theme_color_override("font_pressed_color", Color("#FDF6E3"))
	button.add_theme_color_override("font_disabled_color", Color("#A1A1AA"))
	button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#C2410C"), Color("#92400E"), 1, 8, 5)
	)
	button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#9A3412"), Color("#7C2D12"), 1, 8, 5)
	)
	button.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#7C2D12"), Color("#7C2D12"), 1, 8, 5)
	)
	button.add_theme_stylebox_override(
		"disabled", _panel_style(Color("#3A3A40"), Color("#52525B"), 1, 8, 5)
	)
	button.pressed.connect(callback)
	return button


func _purchase_bimbel(package_id: String) -> void:
	if not GameData.BIMBEL_OPTIONS.has(package_id):
		push_warning("Unknown bimbel package: %s" % package_id)
		return
	var option: Dictionary = GameData.BIMBEL_OPTIONS[package_id]
	var cost := int(option["cost"])
	if GameData.uang_saku < cost:
		return
	var package_name := str(option["name"])
	var duration := int(option["duration_days"])
	var message := "Berlangganan %s selama %d hari." % [
		package_name,
		duration,
	]
	GameData.record_daily_change(0, 0, 0, 0, 0, -cost, message)
	GameData.active_bimbel_id = package_id
	GameData.bimbel_days_left = duration
	_log_phone_purchase(message)


func _purchase_gym_membership(tier_id: String) -> void:
	var tier_option: Dictionary = {}
	for option in GYM_MEMBERSHIP_OPTIONS:
		if str(option["id"]) == tier_id:
			tier_option = option
			break
	if tier_option.is_empty():
		push_warning("Unknown gym membership tier: %s" % tier_id)
		return
	var days := int(tier_option["duration_days"])
	var cost := int(tier_option["cost"])
	if days <= 0 or cost < 0:
		push_warning("Invalid gym membership tier: %s" % tier_id)
		return
	if GameData.uang_saku < cost:
		return
	var message := "Berlangganan %s selama %d hari." % [
		str(tier_option["title"]),
		days,
	]
	GameData.record_daily_change(0, 0, 0, 0, 0, -cost, message)
	GameData.gym_membership_days_left += days
	GameData.gym_membership_tier = tier_id
	_log_phone_purchase(message)
	if _is_selected_afternoon_destination("taman_gym"):
		_add_location_background(
			stage_container, "taman_gym", Color("#CDE7B5")
		)


func _log_phone_purchase(message: String) -> void:
	var daily_logs: Array = GameData.daily_delta.get("daily_logs", [])
	daily_logs.append("%s • %s" % [GameData.get_time_string(), message])
	GameData.daily_delta["daily_logs"] = daily_logs
	_set_news(message)
	_update_ui()
	_update_phone_status()
	_render_phone_app()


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

	score_label = Button.new()
	score_label.custom_minimum_size = Vector2(188, 34)
	score_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	score_label.add_theme_font_size_override("font_size", 10)
	score_label.add_theme_color_override("font_color", Color("#2D1B14"))
	score_label.add_theme_color_override("font_hover_color", Color("#2D1B14"))
	score_label.add_theme_color_override("font_pressed_color", Color("#2D1B14"))
	score_label.add_theme_color_override("font_focus_color", Color("#2D1B14"))
	score_label.add_theme_stylebox_override(
		"normal", _panel_style(Color("#FFF8E7"), Color("#C9A97A"), 1, 5, 4)
	)
	score_label.add_theme_stylebox_override(
		"hover", _panel_style(Color("#FDE68A"), Color("#92400E"), 1, 5, 4)
	)
	score_label.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#EADCC0"), Color("#92400E"), 1, 5, 4)
	)
	score_label.add_theme_stylebox_override(
		"focus", _panel_style(Color("#FDE68A"), Color("#92400E"), 1, 5, 4)
	)
	score_label.pressed.connect(_open_subtest_report)
	values.add_child(score_label)

	return card


func _build_session_stage() -> void:
	if _story_lock_active or stage_container == null:
		return
	_clear_location_background()
	player_portrait = null
	for child in stage_container.get_children():
		if is_instance_valid(child):
			child.queue_free()
	action_buttons.clear()
	player_portrait_texture = null

	var session_index := GameData.get_session_index()
	if session_index == 0:
		current_location = "kelas"
	elif session_index == 1 and not _is_afternoon_location(current_location):
		current_location = "taman_gym"

	if awaiting_after_school_choice and session_index == 1:
		_build_after_school_choice_stage(stage_container)
		return

	match session_index:
		0:
			_build_morning_scene(stage_container)
		1:
			_build_destination_backdrop(stage_container, current_location)
		_:
			_build_night_scene(stage_container)


func _build_morning_scene(stage: Control) -> void:
	if _add_location_background(stage, "kelas", Color("#F7D9A5")):
		_add_morning_foreground(stage)
		return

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
	clock_face.text = "%s\n◷" % GameData.get_time_string().replace(" WIB", "")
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

	_add_morning_foreground(stage)


func _add_morning_foreground(stage: Control) -> void:
	_add_player_portrait(stage)
	_add_location_action_row(stage)


func _add_player_portrait(stage: Control) -> void:
	var portrait := Control.new()
	portrait.position = Vector2(490, 112)
	portrait.size = Vector2(300, 420)
	portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	portrait.z_index = 0
	stage.add_child(portrait)
	player_portrait = portrait
	_portrait_base_y = portrait.position.y

	var fallback := StudentPortraitFallback.new()
	fallback.player_gender = GameData.player_gender
	fallback.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fallback.mouse_filter = Control.MOUSE_FILTER_IGNORE
	portrait.add_child(fallback)

	var texture_rect := TextureRect.new()
	texture_rect.set_anchors_preset(Control.PRESET_TOP_LEFT)
	texture_rect.position = Vector2(-62, -81)
	texture_rect.size = Vector2(419, 488)
	texture_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	texture_rect.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	texture_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var portrait_path := (
		"res://assets/characters/mc_female.png"
		if GameData.player_gender == "female"
		else "res://assets/characters/mc_male.png"
	)
	if ResourceLoader.exists(portrait_path):
		var texture := load(portrait_path) as Texture2D
		if texture != null:
			texture_rect.texture = texture
			fallback.visible = false
	portrait.add_child(texture_rect)
	player_portrait_texture = texture_rect
	_update_mc_expression()
	_apply_player_portrait_mood()


func _update_mc_expression() -> void:
	if not is_instance_valid(player_portrait_texture):
		return

	var expression := "normal"
	if GameData.stress >= 70:
		expression = "stressed"
	elif GameData.stamina <= 30:
		expression = "tired"
	elif GameData.fokus >= 80 and GameData.stress <= 30:
		expression = "happy"
	elif _mc_study_session_active or _get_phone_countdown() <= 14:
		expression = "focused"

	var gender := "female" if GameData.player_gender == "female" else "male"
	var texture_path := str(
		MC_EXPRESSION_TEXTURE_PATHS[gender][expression]
	)
	if not ResourceLoader.exists(texture_path):
		push_warning("MC expression texture is unavailable: %s" % texture_path)
		return
	var texture := load(texture_path) as Texture2D
	if texture == null:
		push_warning("MC expression texture could not be loaded: %s" % texture_path)
		return
	player_portrait_texture.texture = texture


func _apply_player_portrait_mood() -> void:
	if not is_instance_valid(player_portrait):
		return
	var stress_ratio := clampf((float(GameData.stress) - 65.0) / 35.0, 0.0, 1.0)
	player_portrait.modulate = Color(
		1.0,
		1.0 - stress_ratio * 0.1,
		1.0 - stress_ratio * 0.14,
		1.0
	)


func _build_after_school_choice_stage(stage: Control) -> void:
	var has_custom_background := _add_location_background(
		stage, "kelas", Color("#EAD6B7")
	)
	if not has_custom_background:
		_add_room_block(stage, Vector2(0, 360), Vector2(1280, 140), Color("#92400E"))
	_add_player_portrait(stage)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(850, 390)
	panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	panel.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var panel_style := _panel_style(Color("#FDF6E3"), Color("#92400E"), 3, 14, 16)
	panel_style.shadow_color = Color(0.0, 0.0, 0.0, 0.2)
	panel_style.shadow_size = 8
	panel_style.shadow_offset = Vector2(0, 4)
	panel.add_theme_stylebox_override("panel", panel_style)
	center.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	panel.add_child(content)

	var heading := Label.new()
	heading.text = "BEL PULANG SEKOLAH • 13:00 WIB"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 23)
	heading.add_theme_font_override("font", _make_bold_ui_font())
	heading.add_theme_color_override("font_color", Color("#2D1B14"))
	content.add_child(heading)

	var subtitle := Label.new()
	subtitle.text = "Mau langsung ke mana sepulang sekolah hari ini?"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 16)
	subtitle.add_theme_color_override("font_color", Color("#92400E"))
	content.add_child(subtitle)

	var divider := ColorRect.new()
	divider.custom_minimum_size.y = 2
	divider.color = Color("#C2410C")
	divider.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(divider)

	var choices: Array[Dictionary] = [
		{
			"location": "bimbel",
			"title": "Ke Bimbel (Fokus Belajar)",
			"summary": "Latihan intensif, lebih banyak soal PK, PM, dan LBE.",
			"badge": "BELAJAR",
			"icon": "book",
			"fill": "#DCFCE7",
			"hover": "#BBF7D0",
			"pressed": "#86EFAC",
			"theme": "#15803D",
			"announcement": "Sepulang sekolah, langsung gas ke Bimbel Intensif!",
		},
		{
			"location": "cafe",
			"title": "Ke Tempat Kerja (Cari Uang)",
			"summary": "Ambil shift part-time untuk menambah uang saku.",
			"badge": "KERJA",
			"icon": "coin",
			"fill": "#FEF3C7",
			"hover": "#FDE68A",
			"pressed": "#FCD34D",
			"theme": "#D97706",
			"announcement": "Sepulang sekolah, langsung gas cari uang di tempat kerja!",
		},
		{
			"location": "taman_gym",
			"title": "Ke Gym / Taman (Olahraga)",
			"summary": "Gerakkan badan untuk stamina dan pikiran lebih segar.",
			"badge": "OLAHRAGA",
			"icon": "muscle",
			"fill": "#FEE2E2",
			"hover": "#FECACA",
			"pressed": "#FCA5A5",
			"theme": "#DC2626",
			"announcement": "Sepulang sekolah, langsung gas olahraga di gym dan taman!",
		},
		{
			"location": "kamar_tidur",
			"title": "Pulang ke Rumah (Istirahat)",
			"summary": "Tidur siang, santai, atau belajar ringan untuk pulih.",
			"badge": "ISTIRAHAT",
			"icon": "sleep",
			"fill": "#DBEAFE",
			"hover": "#BFDBFE",
			"pressed": "#93C5FD",
			"theme": "#1D4ED8",
			"announcement": "Sepulang sekolah, pulang ke rumah untuk istirahat sejenak.",
		},
	]
	if GameData.active_bimbel_id != "" and GameData.bimbel_days_left > 0:
		var active_bimbel := GameData.get_active_bimbel_option()
		if not active_bimbel.is_empty():
			choices[0]["summary"] = "%s aktif %d hari lagi. Bonus paket berlaku saat belajar." % [
				str(active_bimbel["name"]),
				GameData.bimbel_days_left,
			]
	if _is_bimbel_subscription_required():
		choices[0]["title"] = "Bimbel (Terkunci)"
		choices[0]["summary"] = "Berlangganan bimbel untuk membuka lokasi ini."
		choices[0]["badge"] = "TERKUNCI"
		choices[0]["fill"] = "#E5E7EB"
		choices[0]["hover"] = "#D1D5DB"
		choices[0]["pressed"] = "#9CA3AF"
		choices[0]["theme"] = "#6B7280"
	if GameData.gym_membership_days_left > 0:
		choices[2]["title"] = "Ke Gym (Member)"
		choices[2]["summary"] = "Member aktif %d hari lagi. Latihan di gym lebih hemat stamina." % [
			GameData.gym_membership_days_left,
		]
	var grid := GridContainer.new()
	grid.columns = 2
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.size_flags_vertical = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	content.add_child(grid)
	for choice in choices:
		_add_after_school_choice_card(grid, choice)


func _add_after_school_choice_card(
	grid: GridContainer,
	choice: Dictionary
) -> void:
	var theme_color := Color(str(choice["theme"]))
	var button := Button.new()
	button.custom_minimum_size = Vector2(0, 126)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_vertical = Control.SIZE_EXPAND_FILL
	button.add_theme_stylebox_override(
		"normal", _panel_style(Color(str(choice["fill"])), theme_color, 2, 10, 8)
	)
	button.add_theme_stylebox_override(
		"hover", _panel_style(Color(str(choice["hover"])), theme_color, 3, 10, 8)
	)
	button.add_theme_stylebox_override(
		"pressed", _panel_style(Color(str(choice["pressed"])), theme_color, 3, 10, 8)
	)
	button.add_theme_stylebox_override(
		"focus", _panel_style(Color(str(choice["hover"])), theme_color, 3, 10, 8)
	)
	button.pressed.connect(
		Callable(self, "_choose_after_school_destination").bind(
			str(choice["location"]), str(choice["announcement"])
		)
	)
	grid.add_child(button)

	var margins := MarginContainer.new()
	margins.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margins.add_theme_constant_override("margin_left", 8)
	margins.add_theme_constant_override("margin_right", 8)
	margins.add_theme_constant_override("margin_top", 6)
	margins.add_theme_constant_override("margin_bottom", 6)
	margins.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.add_child(margins)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margins.add_child(row)
	var icon := ActionPlaceholderIcon.new()
	icon.icon_kind = str(choice["icon"])
	icon.custom_minimum_size = Vector2(44, 44)
	icon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(icon)

	var text_column := VBoxContainer.new()
	text_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text_column.alignment = BoxContainer.ALIGNMENT_CENTER
	text_column.add_theme_constant_override("separation", 5)
	text_column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(text_column)

	var badge := PanelContainer.new()
	badge.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	badge.add_theme_stylebox_override(
		"panel", _panel_style(Color("#FDF6E3"), theme_color, 1, 6, 4)
	)
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text_column.add_child(badge)
	var badge_label := Label.new()
	badge_label.text = str(choice["badge"])
	badge_label.add_theme_font_size_override("font_size", 10)
	badge_label.add_theme_font_override("font", _make_bold_ui_font())
	badge_label.add_theme_color_override("font_color", theme_color)
	badge_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	badge.add_child(badge_label)

	var title := Label.new()
	title.text = str(choice["title"])
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_font_size_override("font_size", 16)
	title.add_theme_font_override("font", _make_bold_ui_font())
	title.add_theme_color_override("font_color", Color("#2D1B14"))
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text_column.add_child(title)
	var summary := Label.new()
	summary.text = str(choice["summary"])
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.add_theme_font_size_override("font_size", 11)
	summary.add_theme_color_override("font_color", Color("#5A321E"))
	summary.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text_column.add_child(summary)


func _choose_after_school_destination(location: String, announcement: String) -> void:
	if not awaiting_after_school_choice or GameData.get_session_index() != 1:
		return
	if location not in ["bimbel", "cafe", "taman_gym", "kamar_tidur"]:
		return
	if location == "bimbel" and _is_bimbel_subscription_required():
		_set_news("Kamu belum berlangganan bimbel")
		return

	current_location = location
	afternoon_destination = location
	awaiting_after_school_choice = false
	_mc_study_session_active = false
	if location == "bimbel":
		bimbel_visit_count += 1
	var daily_logs: Array = GameData.daily_delta.get("daily_logs", [])
	daily_logs.append(announcement)
	GameData.daily_delta["daily_logs"] = daily_logs
	_queue_breaking_news(announcement)
	call_deferred("_refresh_ui")


func _build_destination_backdrop(stage: Control, destination: String) -> void:
	var ground_color := Color("#8C694A")
	var has_custom_background := false
	match destination:
		"taman_gym":
			ground_color = Color("#84A96B")
			has_custom_background = _add_location_background(
				stage, destination, Color("#CDE7B5")
			)
			if not has_custom_background:
				_add_full_background(stage, Color("#CDE7B5"))
				for x in [125, 1020]:
					_add_room_block(
						stage, Vector2(x, 170), Vector2(18, 210), Color("#76533A")
					)
					_room_panel(
						stage, Vector2(x - 48, 132), Vector2(114, 92),
						Color("#4E8656"), Color("#76533A"), 2
					)
				_add_room_block(
					stage, Vector2(540, 180), Vector2(12, 150), Color("#4B5563")
				)
				_add_room_block(
					stage, Vector2(710, 180), Vector2(12, 150), Color("#4B5563")
				)
				_add_room_block(
					stage, Vector2(540, 180), Vector2(182, 12), Color("#4B5563")
				)
				_add_room_block(
					stage, Vector2(604, 192), Vector2(12, 108), Color("#D97736")
				)
				_add_room_block(
					stage, Vector2(590, 240), Vector2(40, 10), Color("#D97736")
				)
				_add_room_block(
					stage, Vector2(0, 340), Vector2(1280, 160), ground_color
				)
		"cafe":
			ground_color = Color("#79543D")
			has_custom_background = _add_location_background(
				stage, destination, Color("#E9C99D")
			)
			if not has_custom_background:
				_add_full_background(stage, Color("#E9C99D"))
				_room_panel(
					stage, Vector2(340, 82), Vector2(600, 235),
					Color("#A85F32"), Color("#6B3F24"), 4
				)
				_room_panel(
					stage, Vector2(385, 116), Vector2(510, 126),
					Color("#D6B888"), Color("#6B3F24"), 3
				)
				_add_room_block(
					stage, Vector2(425, 266), Vector2(430, 20), Color("#6B3F24")
				)
				_add_room_block(
					stage, Vector2(470, 286), Vector2(18, 52), Color("#6B3F24")
				)
				_add_room_block(
					stage, Vector2(790, 286), Vector2(18, 52), Color("#6B3F24")
				)
				_add_room_block(
					stage, Vector2(0, 338), Vector2(1280, 162), ground_color
				)
		"bimbel":
			has_custom_background = _add_location_background(
				stage, destination, Color("#F2DDB5")
			)
			ground_color = Color("#C98A58")
			if not has_custom_background:
				_add_full_background(stage, Color("#F2DDB5"))
				_room_panel(
					stage, Vector2(260, 55), Vector2(760, 205),
					Color("#245448"), Color("#6B3F24"), 5
				)
				_add_room_block(stage, Vector2(0, 330), Vector2(1280, 170), ground_color)
				for x in [150, 490, 830]:
					_add_room_block(stage, Vector2(x, 285), Vector2(250, 18), Color("#A85F32"))
					_add_room_block(stage, Vector2(x + 24, 303), Vector2(16, 44), Color("#8C4B2B"))
					_add_room_block(stage, Vector2(x + 210, 303), Vector2(16, 44), Color("#8C4B2B"))
		"jalan_raya":
			ground_color = Color("#625B54")
			has_custom_background = _add_location_background(
				stage, destination, Color("#E8B16D")
			)
			if not has_custom_background:
				_add_full_background(stage, Color("#E8B16D"))
				_room_panel(
					stage, Vector2(365, 72), Vector2(550, 265),
					Color("#D9904E"), Color("#6B3F24"), 4
				)
				_add_room_block(
					stage, Vector2(330, 205), Vector2(620, 38), Color("#B34B35")
				)
				_add_room_block(
					stage, Vector2(0, 338), Vector2(1280, 162), ground_color
				)
				var shop_sign := Label.new()
				shop_sign.text = "WARUNG SORE"
				shop_sign.position = Vector2(490, 104)
				shop_sign.size = Vector2(300, 45)
				shop_sign.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				shop_sign.add_theme_font_size_override("font_size", 25)
				shop_sign.add_theme_color_override("font_color", Color("#FFFBEB"))
				stage.add_child(shop_sign)
		"kamar_tidur":
			has_custom_background = _add_location_background(
				stage, destination, Color("#DCE7F5")
			)
			ground_color = Color("#B38B6D")
			if not has_custom_background:
				_room_panel(
					stage, Vector2(90, 72), Vector2(245, 160),
					Color("#BFDBFE"), Color("#92400E"), 4
				)
				_add_room_block(
					stage, Vector2(207, 72), Vector2(8, 160), Color("#92400E")
				)
				_add_room_block(
					stage, Vector2(90, 148), Vector2(245, 8), Color("#92400E")
				)
				_room_panel(
					stage, Vector2(670, 208), Vector2(390, 118),
					Color("#FDF6E3"), Color("#76533A"), 4
				)
				_add_room_block(
					stage, Vector2(650, 310), Vector2(430, 20), Color("#76533A")
				)
				_add_room_block(
					stage, Vector2(690, 330), Vector2(18, 38), Color("#76533A")
				)
				_add_room_block(
					stage, Vector2(1020, 330), Vector2(18, 38), Color("#76533A")
				)
				_room_panel(
					stage, Vector2(430, 258), Vector2(190, 62),
					Color("#A85F32"), Color("#6B3F24"), 3
				)
				_add_room_block(
					stage, Vector2(450, 320), Vector2(14, 42), Color("#6B3F24")
				)
				_add_room_block(
					stage, Vector2(585, 320), Vector2(14, 42), Color("#6B3F24")
				)
				_add_room_block(
					stage, Vector2(0, 350), Vector2(1280, 150), ground_color
				)
		_:
			return
	if not has_custom_background:
		var ground := ColorRect.new()
		ground.position = Vector2(0, 340)
		ground.size = Vector2(1280, 160)
		ground.color = ground_color
		ground.mouse_filter = Control.MOUSE_FILTER_IGNORE
		stage.add_child(ground)
	if destination == "bimbel":
		_add_bimbel_provider_logo(stage)
	_add_location_switch_button(stage)
	_add_player_portrait(stage)
	_add_location_action_row(stage)


func _is_afternoon_location(location: String) -> bool:
	return (
		location == "taman_gym"
		or location == "cafe"
		or location == "bimbel"
		or location == "jalan_raya"
		or location == "kamar_tidur"
	)


func _is_selected_afternoon_destination(location: String) -> bool:
	return (
		GameData.get_session_index() == 1
		and not awaiting_after_school_choice
		and afternoon_destination == location
		and current_location == location
	)


func _add_location_switch_button(stage: Control) -> void:
	var button := _make_choice_button(
		"PINDAH LOKASI",
		Callable(self, "_open_location_picker"),
		Vector2(176, 42),
		Color("#FDE68A")
	)
	button.anchor_left = 1.0
	button.anchor_right = 1.0
	button.offset_left = -200
	button.offset_top = 12
	button.offset_right = -24
	button.offset_bottom = 54
	button.add_theme_font_size_override("font_size", 12)
	button.z_index = 1
	stage.add_child(button)


func _open_location_picker() -> void:
	var locations := [
		{"text": "TAMAN & GYM", "id": "taman_gym"},
		{"text": "CAFE & WARKOP", "id": "cafe"},
		{
			"text": (
				"RUANG BIMBEL (TERKUNCI)"
				if _is_bimbel_subscription_required()
				else "RUANG BIMBEL"
			),
			"id": "bimbel",
		},
		{"text": "JALAN RAYA", "id": "jalan_raya"},
		{"text": "KAMAR TIDUR", "id": "kamar_tidur"},
	]
	var actions: Array = []
	for location in locations:
		actions.append({
			"text": location["text"],
			"callback": Callable(self, "_select_location").bind(location["id"]),
		})
	_show_modal("PINDAH LOKASI", "Pilih tempat untuk melanjutkan kegiatan:", actions)


func _select_location(location: String) -> void:
	if GameData.get_session_index() != 1 or not _is_afternoon_location(location):
		return
	if location == "bimbel" and _is_bimbel_subscription_required():
		_set_news("Kamu belum berlangganan bimbel")
		return
	current_location = location
	_mc_study_session_active = false
	_set_news("Berpindah lokasi: %s." % location)
	call_deferred("_refresh_ui")


func _add_location_action_row(stage: Control) -> void:
	_current_action_draw = _roll_location_actions(current_location)
	var row := HBoxContainer.new()
	row.anchor_left = 0.0
	row.anchor_top = 1.0
	row.anchor_right = 1.0
	row.anchor_bottom = 1.0
	row.offset_left = 24
	row.offset_top = -120
	row.offset_right = -24
	row.offset_bottom = -12
	row.add_theme_constant_override("separation", 10)
	stage.add_child(row)

	for action in _current_action_draw:
		var button := _make_action_button(
			action,
			Callable(self, "_on_location_action").bind(action),
			Vector2(0, 108)
		)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(button)
		action_buttons.append(button)


func _roll_location_actions(location: String) -> Array:
	var pool: Array = []
	match location:
		"kelas":
			pool = [
				_make_location_action("BELAJAR MATERI", "book", 65.0 / 3.0, "+2 SKOR TO • +2 FOKUS • −4 STAMINA", 2, -4, 0, 2),
				_make_location_action("DRILLING SOAL", "book", 65.0 / 3.0, "+3 SKOR TO • −6 STAMINA • +3 STRESS", 3, -6, 0, 0, 3),
				_make_location_action("DISKUSI SOAL", "book", 65.0 / 3.0, "+1 SKOR TO • +3 FOKUS • −2 STRESS", 1, 0, 0, 3, -2),
				_make_location_action("TIDUR DI KELAS", "sleep", 20.0, "+8 STAMINA • −4 STRESS", 0, 8, 0, 0, -4),
				_make_location_action("JOKI PR TEMAN", "coin", 7.5, "+Rp 10.000 • −4 STAMINA • +3 STRESS", 0, -4, 0, 0, 3, 10000),
				_make_location_action("STRETCHING", "muscle", 7.5, "+2 STAMINA • −2 STRESS", 0, 2, 0, 0, -2),
			]
		"taman_gym":
			pool = [
				_make_location_action("ANGKAT BEBAN", "muscle", 32.5, "−5 STAMINA", 0, -5),
				_make_location_action("JOGGING SORE", "muscle", 32.5, "+3 STAMINA • −5 STRESS", 0, 3, 0, 0, -5),
				_make_location_action("BERSIH-BERSIH GYM", "coin", 35.0 / 3.0, "+Rp 12.000 • −6 STAMINA", 0, -6, 0, 0, 0, 12000),
				_make_location_action("TIDURAN DI TAMAN", "sleep", 35.0 / 3.0, "+7 STAMINA • −4 STRESS", 0, 7, 0, 0, -4),
				_make_location_action("BACA FLASHCARD", "book", 35.0 / 3.0, "+2 SKOR TO", 2),
			]
		"cafe":
			pool = [
				_make_location_action("BELAJAR DI CAFE", "book", 30.0, "−Rp 5.000 • +3 SKOR TO • +3 FOKUS", 3, 0, 0, 3, 0, -5000),
				_make_location_action("BEDAH SOAL", "book", 30.0, "+3 SKOR TO • −5 STAMINA", 3, -5),
				_make_location_action("PART-TIME TOKO SERBA ADA", "coin", 40.0 / 3.0, "+Rp 15.000 • −7 STAMINA", 0, -7, 0, 0, 0, 15000),
				_make_location_action("NGOPI SANTAI", "sleep", 40.0 / 3.0, "−Rp 3.000 • +6 STAMINA • −5 STRESS", 0, 6, 0, 0, -5, -3000),
				_make_location_action("PEREGANGAN", "muscle", 40.0 / 3.0, "+2 STAMINA", 0, 2),
			]
		"bimbel":
			pool = [
				_make_location_action("DRILLING TPS", "book", 75.0 / 2.0, "+4 SKOR TO • −7 STAMINA • +4 STRESS", 4, -7, 0, 0, 4),
				_make_location_action("KELAS INTENSIF", "book", 75.0 / 2.0, "+3 SKOR TO • +2 FOKUS • −5 STAMINA", 3, -5, 0, 2),
				_make_location_action("BANTU ADMIN BIMBEL", "coin", 25.0 / 2.0, "+Rp 12.000 • −5 STAMINA", 0, -5, 0, 0, 0, 12000),
				_make_location_action("POWER NAP", "sleep", 25.0 / 2.0, "+6 STAMINA • −3 STRESS", 0, 6, 0, 0, -3),
			]
		"kamar_tidur":
			pool = [
				_make_location_action("TIDUR SIANG", "sleep", 40.0, "+10 STAMINA • −6 STRESS", 0, 10, 0, 0, -6),
				_make_location_action("SANTAI DI RUMAH", "sleep", 35.0, "+8 STAMINA • −6 STRESS", 0, 8, 0, 0, -6),
				_make_location_action("BELAJAR RINGAN", "book", 15.0, "+2 SKOR TO • +2 FOKUS", 2, 0, 0, 2),
				_make_location_action("RAPIKAN KAMAR", "sleep", 10.0, "+6 STAMINA • −4 STRESS", 0, 6, 0, 0, -4),
			]
		"jalan_raya":
			pool = [
				_make_location_action("KERJA PARUH WAKTU", "coin", 30.0, "+Rp 15.000 • −7 STAMINA • +3 STRESS", 0, -7, 0, 0, 3, 15000),
				_make_location_action("JAGA STAND", "coin", 30.0, "+Rp 12.000 • −5 STAMINA", 0, -5, 0, 0, 0, 12000),
				_make_location_action("LARI SORE", "muscle", 40.0 / 3.0, "−5 STAMINA", 0, -5),
				_make_location_action("ISTIRAHAT HALTE", "sleep", 40.0 / 3.0, "+6 STAMINA", 0, 6),
				_make_location_action("BACA CATATAN", "book", 40.0 / 3.0, "+2 SKOR TO", 2),
			]
		_:
			return _fallback_location_actions()

	if _is_selected_afternoon_destination(location):
		var favored_category := ""
		match location:
			"cafe":
				favored_category = "coin"
			"taman_gym":
				favored_category = "muscle"
			"bimbel":
				favored_category = "book"
		for action in pool:
			if str(action["icon"]) == favored_category:
				match favored_category:
					"coin":
						action["weight"] = float(action["weight"]) * 12.0
					"muscle":
						action["weight"] = float(action["weight"]) * 5.0
					"book":
						action["weight"] = float(action["weight"]) * 1.5

	var weighted_pool: Array = []
	var total_weight := 0.0
	for action in pool:
		if not action is Dictionary:
			continue
		var weight := float(action.get("weight", 0.0))
		if weight <= 0.0:
			continue
		weighted_pool.append(action)
		total_weight += weight
	if weighted_pool.is_empty() or total_weight <= 0.0:
		return _fallback_location_actions()

	var drawn_actions: Array = []
	var attempts := 0
	var max_attempts := 16
	while drawn_actions.size() < 4 and attempts < max_attempts:
		attempts += 1
		var roll := randf_range(0.0, total_weight)
		var selected: Dictionary = {}
		for action in weighted_pool:
			roll -= float(action["weight"])
			if roll < 0.0:
				selected = action
				break
		if selected.is_empty():
			break
		var action_copy: Dictionary = selected.duplicate()
		if str(action_copy["icon"]) == "book":
			action_copy["subtest_code"] = _roll_location_subtest(location)
		var drawn_action := _scale_location_action(action_copy, location)
		if str(drawn_action["icon"]) == "book":
			_assign_subtest_to_action(drawn_action, location)
		drawn_actions.append(drawn_action)
	while drawn_actions.size() < 4:
		drawn_actions.append(_safe_default_action())
	return drawn_actions


func _assign_subtest_to_action(action: Dictionary, location: String) -> void:
	var subtest_code := str(action.get("subtest_code", ""))
	if subtest_code.is_empty():
		subtest_code = _roll_location_subtest(location)
	var subtest_info: Dictionary = GameData.SUBTEST_INFO[subtest_code]
	var topic_level := clampi(
		int(action.get("level", GameData.get_subtest_level(subtest_code))),
		0,
		10
	)
	var topic_name := GameData.get_subtest_topic(subtest_code, topic_level)
	var prediction := GameData.get_subtest_range(subtest_code)
	action["subtest_code"] = subtest_code
	action["subtest_topic"] = topic_name
	action["topic_level"] = topic_level
	var study_bonus := GameData.get_active_bimbel_study_bonus(
		subtest_code, location
	)
	if study_bonus > 0:
		var previous_details := str(action["details"])
		action["min_gain"] = int(action["min_gain"]) + study_bonus
		action["max_gain"] = int(action["max_gain"]) + study_bonus
		action["details"] = _format_action_stat_preview(action)
		action["log"] = "%s: %s." % [action["title"], action["details"]]
		action["tooltip_text"] = str(action["tooltip_text"]).replace(
			previous_details, str(action["details"])
		)
	action["tooltip_text"] += "\n%s • Lv. %d: %s\nEstimasi terendah %s: %d ~ 1000" % [
		str(subtest_info["name"]),
		topic_level,
		topic_name,
		subtest_code,
		prediction.x,
	]


func _roll_location_subtest(location: String) -> String:
	var weighted_subtests: Array = []
	match location:
		"kelas":
			weighted_subtests = [
				{"code": "PU", "weight": 3.0},
				{"code": "PK", "weight": 1.0},
				{"code": "PM", "weight": 1.0},
				{"code": "PPU", "weight": 3.0},
				{"code": "PBM", "weight": 3.0},
				{"code": "LBI", "weight": 1.0},
				{"code": "LBE", "weight": 1.0},
			]
		"bimbel":
			weighted_subtests = [
				{"code": "PU", "weight": 1.0},
				{"code": "PK", "weight": 3.0},
				{"code": "PM", "weight": 3.0},
				{"code": "PPU", "weight": 1.0},
				{"code": "PBM", "weight": 1.0},
				{"code": "LBI", "weight": 1.0},
				{"code": "LBE", "weight": 3.0},
			]
		_:
			weighted_subtests = [
				{"code": "PU", "weight": 3.0},
				{"code": "PK", "weight": 1.0},
				{"code": "PM", "weight": 1.0},
				{"code": "PPU", "weight": 1.0},
				{"code": "PBM", "weight": 1.0},
				{"code": "LBI", "weight": 3.0},
				{"code": "LBE", "weight": 3.0},
			]

	var total_weight := 0.0
	for entry in weighted_subtests:
		total_weight += float(entry["weight"])
	var roll := randf_range(0.0, total_weight)
	for entry in weighted_subtests:
		roll -= float(entry["weight"])
		if roll < 0.0:
			return str(entry["code"])
	return "PU"


func _fallback_location_actions() -> Array:
	var fallback_actions: Array = []
	for _slot in range(4):
		fallback_actions.append(_safe_default_action())
	return fallback_actions


func _safe_default_action() -> Dictionary:
	return _scale_location_action(
		_make_location_action("ISTIRAHAT", "sleep", 1.0, "+8 STAMINA", 0, 4)
	)


func _make_location_action(
	title: String,
	icon: String,
	weight: float,
	details: String,
	score_delta: int = 0,
	stamina_delta: int = 0,
	max_stamina_delta: int = 0,
	focus_delta: int = 0,
	stress_delta: int = 0,
	money_delta: int = 0
) -> Dictionary:
	return {
		"title": title,
		"icon": icon,
		"weight": weight,
		"details": details,
		"score_delta": score_delta,
		"stamina_delta": stamina_delta,
		"max_stamina_delta": max_stamina_delta,
		"focus_delta": focus_delta,
		"stress_delta": stress_delta,
		"money_delta": money_delta,
		"log": "%s: %s." % [title, details],
	}


func _scale_location_action(
	action: Dictionary, location: String = ""
) -> Dictionary:
	var icon_kind := str(action["icon"])
	var level := 0
	var level_ratio := 0.0
	if icon_kind == "book" and action.has("subtest_code"):
		level = clampi(
			GameData.get_subtest_level(str(action["subtest_code"])), 0, 10
		)
		level_ratio = float(level) / 10.0
	elif icon_kind != "sleep":
		level = clampi(GameData.get_skill_level(icon_kind), 0, 10)
		level_ratio = float(level) / 10.0

	var score_delta := int(action["score_delta"])
	var min_gain := 0
	var max_gain := 0
	var stamina_delta := int(action["stamina_delta"])
	var focus_delta := int(action["focus_delta"])
	var stress_delta := int(action["stress_delta"])
	var money_delta := int(action["money_delta"])
	var action_title := str(action["title"])
	match icon_kind:
		"book":
			var intense_study := action_title in [
				"DRILLING SOAL",
				"BEDAH SOAL",
				"DRILLING TPS",
				"KELAS INTENSIF",
			]
			min_gain = roundi(lerpf(2.0 if intense_study else 1.0, 4.0, level_ratio))
			max_gain = roundi(lerpf(4.0 if intense_study else 3.0, 8.0, level_ratio))
			if _is_selected_afternoon_destination("bimbel"):
				min_gain += 1
				max_gain += 1
			var study_stress_start := 12.0 if intense_study else 8.0
			var study_stress_end := 6.0 if intense_study else 4.0
			stress_delta = roundi(
				lerpf(study_stress_start, study_stress_end, level_ratio)
			)
		"muscle":
			stamina_delta = -BASE_EXERCISE_STAMINA_COST
			stress_delta = roundi(lerpf(-1.0, -3.0, level_ratio))
		"coin":
			money_delta = roundi(lerpf(6.0, 25.0, level_ratio)) * 1000
			var intense_work := _display_compatible_action_text(action_title) in [
				"JOKI PR TEMAN",
				"PART-TIME TOKO SERBA ADA",
				"KERJA PARUH WAKTU",
				"BANTU ADMIN BIMBEL",
			]
			var work_stress_start := 12.0 if intense_work else 8.0
			var work_stress_end := 6.0 if intense_work else 4.0
			stress_delta = roundi(
				lerpf(work_stress_start, work_stress_end, level_ratio)
			)
		"sleep":
			stamina_delta = clampi(stamina_delta + 4, 8, 12)
			stress_delta = clampi(stress_delta - 1, -6, -4)

	if stamina_delta < 0:
		stamina_delta = roundi(
			float(stamina_delta) * GameData.get_stamina_cost_multiplier()
		)
	if icon_kind == "muscle" and _is_selected_afternoon_destination("taman_gym"):
		stamina_delta += 2
	if (
		icon_kind == "muscle"
		and location == "taman_gym"
		and GameData.gym_membership_days_left > 0
	):
		if stamina_delta < 0:
			var stamina_multiplier := 0.8
			if GameData.gym_membership_tier == "premium":
				stamina_multiplier = 0.65
			stamina_delta = roundi(float(stamina_delta) * stamina_multiplier)
		if GameData.gym_membership_tier == "premium":
			if stress_delta < 0:
				stress_delta = roundi(float(stress_delta) * 1.5)
			focus_delta += 5
	if stamina_delta < 0:
		var stamina_cost_multiplier := 1.0
		match icon_kind:
			"muscle":
				stamina_cost_multiplier = EXERCISE_STAMINA_COST_MULTIPLIER
			"coin":
				stamina_cost_multiplier = WORK_STAMINA_COST_MULTIPLIER
		if stamina_cost_multiplier != 1.0:
			stamina_delta = roundi(
				float(stamina_delta) * stamina_cost_multiplier
			)
	if icon_kind == "book":
		var bimbel_option := GameData.get_active_bimbel_option()
		if not bimbel_option.is_empty():
			var study_location := str(
				bimbel_option.get("study_location", "bimbel")
			)
			var applies_here := (
				study_location == "anywhere" or location == study_location
			)
			if applies_here:
				var stamina_multiplier := float(
					bimbel_option.get("stamina_cost_multiplier", 1.0)
				)
				if stamina_delta < 0 and stamina_multiplier != 1.0:
					stamina_delta = roundi(
						float(stamina_delta) * stamina_multiplier
					)
				var stress_multiplier := float(
					bimbel_option.get("stress_multiplier", 1.0)
				)
				if stress_delta > 0 and stress_multiplier != 1.0:
					stress_delta = roundi(
						float(stress_delta) * stress_multiplier
					)
	if icon_kind == "coin" and _is_selected_afternoon_destination("cafe"):
		money_delta += 8000

	action["score_delta"] = score_delta
	if icon_kind == "book":
		action["min_gain"] = min_gain
		action["max_gain"] = max_gain
	action["stamina_delta"] = stamina_delta
	action["focus_delta"] = focus_delta
	action["stress_delta"] = stress_delta
	action["money_delta"] = money_delta
	action["level"] = level
	action["details"] = _format_action_stat_preview(action)
	action["log"] = "%s: %s." % [action["title"], action["details"]]
	action["tooltip_text"] = action["details"]
	if icon_kind != "sleep":
		var required_exp := GameData.get_skill_exp_required(icon_kind)
		var current_exp := GameData.get_skill_exp(icon_kind)
		if icon_kind == "book" and action.has("subtest_code"):
			var subtest_code := str(action["subtest_code"])
			required_exp = GameData.get_subtest_exp_required(subtest_code)
			current_exp = GameData.get_subtest_exp(subtest_code)
		if level >= 10:
			action["tooltip_text"] += "\nLv. 10 • EXP: MAX / MAX"
		else:
			action["tooltip_text"] += "\nLv. %d • EXP: %d / %d" % [
				level, current_exp, required_exp
			]
		if icon_kind == "muscle":
			action["tooltip_text"] += "\nEfisiensi stamina latihan: %d%% lebih hemat dari Lv. 0" % [
				GameData.get_exercise_stamina_discount_percent(),
			]
	return action


func _format_action_stat_preview(action: Dictionary) -> String:
	var parts := PackedStringArray()
	var score_delta := int(action["score_delta"])
	var stamina_delta := int(action["stamina_delta"])
	var focus_delta := int(action["focus_delta"])
	var stress_delta := int(action["stress_delta"])
	var money_delta := int(action["money_delta"])
	if str(action["icon"]) == "book":
		parts.append("+%d ~ %d SKOR TO" % [
			int(action.get("min_gain", 1)),
			int(action.get("max_gain", 1)),
		])
	elif score_delta != 0:
		parts.append("%s SKOR TO" % _format_signed(score_delta))
	if stamina_delta != 0:
		parts.append("%s STAMINA" % _format_signed(stamina_delta))
	if focus_delta != 0:
		parts.append("%s FOKUS" % _format_signed(focus_delta))
	if stress_delta != 0:
		parts.append("%s STRESS" % _format_signed(stress_delta))
	if money_delta != 0:
		parts.append(_format_money_delta(money_delta))
	return " • ".join(parts)


func _build_night_scene(stage: Control) -> void:
	var has_custom_background := _add_location_background(
		stage, "kamar_tidur", Color("#34231C")
	)
	if not has_custom_background:
		for seam_y in [118, 302, 492]:
			var wood_seam := ColorRect.new()
			wood_seam.position = Vector2(0, seam_y)
			wood_seam.size = Vector2(1280, 2)
			wood_seam.color = Color("#51362A")
			wood_seam.mouse_filter = Control.MOUSE_FILTER_IGNORE
			stage.add_child(wood_seam)
	_add_player_portrait(stage)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(center)
	var paper := PanelContainer.new()
	paper.custom_minimum_size = Vector2(680, 450)
	paper.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	paper.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var paper_style := _panel_style(Color("#FDF6E3"), Color("#BFA987"), 1, 3, 0)
	paper_style.shadow_color = Color(0.0, 0.0, 0.0, 0.38)
	paper_style.shadow_size = 12
	paper_style.shadow_offset = Vector2(0, 7)
	paper.add_theme_stylebox_override("panel", paper_style)
	center.add_child(paper)

	var paper_layer := Control.new()
	paper_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	paper_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	paper.add_child(paper_layer)
	var margin_line := ColorRect.new()
	margin_line.position = Vector2(44, 18)
	margin_line.size = Vector2(1, 414)
	margin_line.color = Color("#C2410C", 0.48)
	margin_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	paper_layer.add_child(margin_line)
	for rule_index in range(1, 14):
		var rule := ColorRect.new()
		rule.position = Vector2(52, 64 + rule_index * 26)
		rule.size = Vector2(608, 1)
		rule.color = Color("#B7A98C", 0.42)
		rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
		paper_layer.add_child(rule)

	var page_margin := MarginContainer.new()
	page_margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	page_margin.add_theme_constant_override("margin_left", 62)
	page_margin.add_theme_constant_override("margin_right", 22)
	page_margin.add_theme_constant_override("margin_top", 17)
	page_margin.add_theme_constant_override("margin_bottom", 14)
	page_margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	paper_layer.add_child(page_margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 5)
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	page_margin.add_child(content)

	var delta: Dictionary = GameData.daily_delta
	var visible_day := mini(GameData.current_day, GameData.max_days)
	var remaining_days := maxi(0, GameData.max_days - visible_day)
	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 8)
	header.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(header)
	var title := Label.new()
	title.text = "Catatan Hari ke-%d (H-%d Menuju UTBK)" % [
		visible_day,
		remaining_days,
	]
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 19)
	title.add_theme_font_override("font", _make_notebook_title_font())
	title.add_theme_color_override("font_color", Color("#2D1B14"))
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(title)
	var monologue := Label.new()
	monologue.text = _generate_night_monologue()
	monologue.custom_minimum_size.y = 62
	monologue.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	monologue.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	monologue.add_theme_font_size_override("font_size", 13)
	monologue.add_theme_color_override("font_color", Color("#2D1B14"))
	monologue.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(monologue)

	var summary_strip := PanelContainer.new()
	summary_strip.custom_minimum_size.y = 34
	summary_strip.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#F3E9CF"), Color("#D6C6A7"), 1, 5, 5)
	)
	summary_strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(summary_strip)
	var stats := HBoxContainer.new()
	stats.add_theme_constant_override("separation", 4)
	stats.mouse_filter = Control.MOUSE_FILTER_IGNORE
	summary_strip.add_child(stats)
	_add_notebook_stat(stats, "Skor TO", int(delta.get("skor", 0)))
	_add_notebook_stat(stats, "Stamina", int(delta.get("stamina", 0)))
	_add_notebook_stat(stats, "Stress", int(delta.get("stress", 0)))
	_add_notebook_stat(stats, "Uang", int(delta.get("uang", 0)), true)

	var activity_heading := Label.new()
	activity_heading.text = "Yang kulakukan hari ini"
	activity_heading.add_theme_font_size_override("font_size", 13)
	activity_heading.add_theme_font_override("font", _make_bold_ui_font())
	activity_heading.add_theme_color_override("font_color", Color("#2D1B14"))
	activity_heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(activity_heading)

	var activity_scroll := ScrollContainer.new()
	activity_scroll.custom_minimum_size.y = 112
	activity_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	activity_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	activity_scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	content.add_child(activity_scroll)
	var activity_list := VBoxContainer.new()
	activity_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	activity_list.add_theme_constant_override("separation", 2)
	activity_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
	activity_scroll.add_child(activity_list)
	var timeline: Array = delta.get("timeline", [])
	if timeline.is_empty():
		var empty_note := Label.new()
		empty_note.text = "Belum ada aktivitas yang tercatat hari ini."
		empty_note.custom_minimum_size.y = 24
		empty_note.add_theme_font_size_override("font_size", 12)
		empty_note.add_theme_color_override("font_color", Color("#2D1B14"))
		empty_note.mouse_filter = Control.MOUSE_FILTER_IGNORE
		activity_list.add_child(empty_note)
	else:
		for entry in timeline:
			if not entry is Dictionary:
				continue
			var activity := Label.new()
			activity.text = "%s - %s" % [
				str(entry.get("time", "")),
				_display_compatible_action_text(
					str(entry.get("title", "Aktivitas"))
				),
			]
			activity.custom_minimum_size.y = 22
			activity.add_theme_font_size_override("font_size", 12)
			activity.add_theme_color_override("font_color", Color("#2D1B14"))
			activity.mouse_filter = Control.MOUSE_FILTER_IGNORE
			activity_list.add_child(activity)

	var sleep_button := _make_choice_button(
		"Matikan Lampu & Tidur (Lanjut Hari ke-%d)" % (GameData.current_day + 1),
		Callable(self, "_on_sleep_next_day"),
		Vector2(0, 46),
		Color("#C2410C")
	)
	sleep_button.add_theme_font_size_override("font_size", 14)
	sleep_button.add_theme_color_override("font_color", Color("#FDF6E3"))
	sleep_button.add_theme_color_override("font_hover_color", Color("#FDF6E3"))
	sleep_button.add_theme_color_override("font_pressed_color", Color("#FDF6E3"))
	sleep_button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#C2410C"), Color("#92400E"), 2, 8, 8)
	)
	sleep_button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#9A3412"), Color("#7C2D12"), 2, 8, 8)
	)
	sleep_button.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#7C2D12"), Color("#7C2D12"), 2, 8, 8)
	)
	sleep_button.add_theme_stylebox_override(
		"focus", _panel_style(Color("#9A3412"), Color("#7C2D12"), 2, 8, 8)
	)
	content.add_child(sleep_button)
	action_buttons.append(sleep_button)


func _make_notebook_title_font() -> FontVariation:
	var font := FontVariation.new()
	font.base_font = ThemeDB.fallback_font
	font.variation_embolden = 0.15
	font.variation_transform = Transform2D(
		Vector2(1, 0), Vector2(-0.1, 1), Vector2.ZERO
	)
	return font


func _add_notebook_stat(
	container: HBoxContainer,
	title: String,
	value: int,
	is_money: bool = false
) -> void:
	var label := Label.new()
	var formatted_value := _format_money_delta(value) if is_money else _format_signed(value)
	label.text = "%s  %s" % [title, formatted_value]
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 11)
	label.add_theme_font_override("font", _make_bold_ui_font())
	label.add_theme_color_override("font_color", Color("#2D1B14"))
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(label)


func _generate_night_monologue() -> String:
	var timeline: Array = GameData.daily_delta.get("timeline", [])
	var study_count := 0
	var exercise_count := 0
	var work_count := 0
	var rest_count := 0
	for entry in timeline:
		if not entry is Dictionary:
			continue
		match str(entry.get("category", "")):
			"book":
				study_count += 1
			"muscle":
				exercise_count += 1
			"coin":
				work_count += 1
			"sleep":
				rest_count += 1

	var first_sentence := "Hari ini rasanya panjang, dan aku masih belajar menerima kalau progres kecil juga tetap progres."
	var busiest_count := maxi(maxi(study_count, exercise_count), maxi(work_count, rest_count))
	if GameData.stress > 75:
		first_sentence = "Kepalaku masih pening setelah menatap rumus TPS seharian; rasanya perlu berhenti sebentar dan menarik napas."
	elif work_count > 0 and work_count >= busiest_count:
		if GameData.uang_saku < 15000:
			first_sentence = "Punggung pegal habis kerja, sementara dompet masih terasa tipis; semoga besok ada waktu buat istirahat."
		else:
			first_sentence = "Punggung pegal habis bantu cari uang hari ini, tapi setidaknya kebutuhan kos sedikit lebih aman."
	elif study_count > 0 and exercise_count > 0 and absi(study_count - exercise_count) <= 2:
		first_sentence = "Hari ini sempat belajar dan olahraga; capek, tapi ada rasa bangga kecil karena badan dan otak sama-sama diajak bergerak."
	elif study_count >= exercise_count and study_count >= work_count and study_count > 0:
		first_sentence = "Seharian berkutat dengan soal dan catatan; beberapa rumus masih bikin pusing, tapi ada yang mulai terasa masuk."
	elif exercise_count > 0 and exercise_count >= study_count:
		first_sentence = "Badan terasa lebih ringan setelah bergerak, walau energi malam ini mulai menipis."
	elif rest_count > 0:
		first_sentence = "Hari ini aku lebih banyak mengambil jeda; semoga istirahat kecil ini cukup untuk mengisi tenaga lagi."

	var status_sentence := "Sekarang stres %d%%, stamina %d, dan uang tersisa Rp %s." % [
		GameData.stress,
		GameData.stamina,
		_format_money(GameData.uang_saku),
	]
	return "%s %s" % [first_sentence, status_sentence]


func _build_night_scene_dashboard_legacy(stage: Control) -> void:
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
	card.custom_minimum_size = Vector2(960, 475)
	card.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	card.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FDF6E3"), Color("#C2410C"), 2, 14, 14)
	)
	center.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 8)
	card.add_child(content)
	var delta: Dictionary = GameData.daily_delta
	var visible_day := mini(GameData.current_day, GameData.max_days)
	var remaining_days := maxi(0, GameData.max_days - visible_day)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 12)
	header.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(header)
	var heading := Label.new()
	heading.text = "EVALUASI HARIAN • HARI KE-%d (H-%d MENUJU UTBK)" % [
		visible_day,
		remaining_days,
	]
	heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 17)
	heading.add_theme_font_override("font", _make_bold_ui_font())
	heading.add_theme_color_override("font_color", Color("#2D1B14"))
	heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(heading)

	var grade := _get_daily_grade(
		int(delta.get("skor", 0)), GameData.stress, GameData.stamina
	)
	var grade_fill: Color = grade["fill"]
	var grade_border: Color = grade["border"]
	var grade_text: Color = grade["text"]
	var grade_badge := PanelContainer.new()
	grade_badge.add_theme_stylebox_override(
		"panel",
		_panel_style(grade_fill, grade_border, 1, 10, 8)
	)
	grade_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(grade_badge)
	var grade_label := Label.new()
	grade_label.text = str(grade["label"])
	grade_label.add_theme_font_size_override("font_size", 13)
	grade_label.add_theme_font_override("font", _make_bold_ui_font())
	grade_label.add_theme_color_override("font_color", grade_text)
	grade_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	grade_badge.add_child(grade_label)

	var dashboard := HBoxContainer.new()
	dashboard.size_flags_vertical = Control.SIZE_EXPAND_FILL
	dashboard.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dashboard.size_flags_stretch_ratio = 1.0
	dashboard.add_theme_constant_override("separation", 16)
	dashboard.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(dashboard)

	var left_column := VBoxContainer.new()
	left_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left_column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	left_column.size_flags_stretch_ratio = 44.0
	left_column.add_theme_constant_override("separation", 8)
	left_column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	dashboard.add_child(left_column)

	var stats_grid := GridContainer.new()
	stats_grid.columns = 2
	stats_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stats_grid.add_theme_constant_override("h_separation", 8)
	stats_grid.add_theme_constant_override("v_separation", 6)
	stats_grid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	left_column.add_child(stats_grid)
	_add_summary_stat(stats_grid, "Skor TO", _format_signed(int(delta.get("skor", 0))), int(delta.get("skor", 0)))
	_add_summary_stat(stats_grid, "Stamina", _format_signed(int(delta.get("stamina", 0))), int(delta.get("stamina", 0)))
	_add_summary_stat(stats_grid, "Stamina Cap", str(GameData.MAX_STAMINA), 0)
	_add_summary_stat(stats_grid, "Fokus", _format_signed(int(delta.get("fokus", 0))), int(delta.get("fokus", 0)))
	_add_summary_stat(stats_grid, "Stress", _format_signed(int(delta.get("stress", 0))), int(delta.get("stress", 0)), true)
	_add_summary_stat(stats_grid, "Uang", _format_money_delta(int(delta.get("uang", 0))), int(delta.get("uang", 0)))

	var skill_strip := PanelContainer.new()
	skill_strip.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#F3E9CF"), Color("#C9A97A"), 1, 8, 8)
	)
	skill_strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	left_column.add_child(skill_strip)
	var skill_label := Label.new()
	skill_label.text = "7 Subtes Terpisah  •  Olahraga Lv.%d  •  Kerja Lv.%d" % [
		GameData.get_skill_level("muscle"),
		GameData.get_skill_level("coin"),
	]
	skill_label.add_theme_font_size_override("font_size", 12)
	skill_label.add_theme_color_override("font_color", Color("#2D1B14"))
	skill_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	skill_strip.add_child(skill_label)

	var target_card := PanelContainer.new()
	target_card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	target_card.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#C9A97A"), 1, 8, 8)
	)
	target_card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	left_column.add_child(target_card)
	var target_content := VBoxContainer.new()
	target_content.add_theme_constant_override("separation", 4)
	target_content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	target_card.add_child(target_content)
	var target_heading := Label.new()
	target_heading.text = "TARGET PTN"
	target_heading.add_theme_font_size_override("font_size", 12)
	target_heading.add_theme_font_override("font", _make_bold_ui_font())
	target_heading.add_theme_color_override("font_color", Color("#92400E"))
	target_heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	target_content.add_child(target_heading)
	var target_progress := ProgressBar.new()
	target_progress.custom_minimum_size = Vector2(0, 10)
	target_progress.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	target_progress.show_percentage = false
	target_progress.add_theme_stylebox_override(
		"background", _panel_style(Color("#EADCC0"), Color("#C9A97A"), 1, 5, 0)
	)
	target_progress.add_theme_stylebox_override(
		"fill", _panel_style(Color("#C2410C"), Color("#C2410C"), 0, 5, 0)
	)
	target_progress.mouse_filter = Control.MOUSE_FILTER_IGNORE
	target_content.add_child(target_progress)
	var target_status := Label.new()
	target_status.add_theme_font_size_override("font_size", 11)
	target_status.add_theme_color_override("font_color", Color("#2D1B14"))
	target_status.mouse_filter = Control.MOUSE_FILTER_IGNORE
	target_content.add_child(target_status)
	if not GameData.selected_majors.is_empty():
		var target_major: Dictionary = GameData.selected_majors[0]
		var passing_grade := maxi(1, int(target_major.get("passing_grade", 1)))
		var score := GameData.skor_tryout
		var shortfall := maxi(0, passing_grade - score)
		target_heading.text = "TARGET PTN • %s" % str(target_major.get("prodi", "PRODI"))
		target_progress.max_value = passing_grade
		target_progress.value = clampi(score, 0, passing_grade)
		if shortfall > 0:
			target_status.text = "Target PTN: %d / %d PG (Kurang %d poin lagi!)" % [
				score,
				passing_grade,
				shortfall,
			]
		else:
			target_status.text = "Target PTN: %d / %d PG (Target tercapai!)" % [
				score,
				passing_grade,
			]
	else:
		target_progress.max_value = 100.0
		target_progress.value = 0.0
		target_status.text = "Pilih prodi utama untuk melihat passing grade."

	var right_column := VBoxContainer.new()
	right_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	right_column.size_flags_stretch_ratio = 56.0
	right_column.add_theme_constant_override("separation", 6)
	right_column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	dashboard.add_child(right_column)
	var timeline_heading := Label.new()
	timeline_heading.text = "TIMELINE AKTIVITAS HARI INI"
	timeline_heading.add_theme_font_size_override("font_size", 15)
	timeline_heading.add_theme_font_override("font", _make_bold_ui_font())
	timeline_heading.add_theme_color_override("font_color", Color("#2D1B14"))
	timeline_heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	right_column.add_child(timeline_heading)

	var activity_scroll := ScrollContainer.new()
	activity_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	activity_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	activity_scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	right_column.add_child(activity_scroll)
	var timeline_list := VBoxContainer.new()
	timeline_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	timeline_list.add_theme_constant_override("separation", 5)
	timeline_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
	activity_scroll.add_child(timeline_list)
	var timeline: Array = delta.get("timeline", [])
	if timeline.is_empty():
		var empty_timeline := Label.new()
		empty_timeline.text = "Belum ada aktivitas yang tercatat hari ini."
		empty_timeline.add_theme_font_size_override("font_size", 12)
		empty_timeline.add_theme_color_override("font_color", Color("#6B5140"))
		empty_timeline.mouse_filter = Control.MOUSE_FILTER_IGNORE
		timeline_list.add_child(empty_timeline)
	else:
		for entry in timeline:
			if entry is Dictionary:
				_add_timeline_entry(timeline_list, entry)

	var mentor_banner := PanelContainer.new()
	mentor_banner.custom_minimum_size.y = 46
	mentor_banner.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#F6E8C9"), Color("#D6A53B"), 1, 9, 8)
	)
	mentor_banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(mentor_banner)
	var mentor_content := VBoxContainer.new()
	mentor_content.add_theme_constant_override("separation", 2)
	mentor_content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mentor_banner.add_child(mentor_content)
	var mentor_heading := Label.new()
	mentor_heading.text = "CATATAN MENTOR"
	mentor_heading.add_theme_font_size_override("font_size", 10)
	mentor_heading.add_theme_font_override("font", _make_bold_ui_font())
	mentor_heading.add_theme_color_override("font_color", Color("#92400E"))
	mentor_heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mentor_content.add_child(mentor_heading)
	var mentor_advice := Label.new()
	mentor_advice.text = _get_mentor_feedback(delta)
	mentor_advice.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mentor_advice.add_theme_font_size_override("font_size", 12)
	mentor_advice.add_theme_color_override("font_color", Color("#2D1B14"))
	mentor_advice.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mentor_content.add_child(mentor_advice)

	var sleep_button_text := (
		"Menuju ke Tes UTBK"
		if GameData.current_day >= GameData.max_days
		else "TIDUR & LANJUT HARI BERIKUTNYA (07:00 WIB)  •  +35 Stamina, -18 Stress"
	)
	var sleep_button := _make_choice_button(
		sleep_button_text,
		Callable(self, "_on_sleep_next_day"),
		Vector2(0, 52),
		Color("#C2410C")
	)
	sleep_button.add_theme_font_size_override("font_size", 14)
	sleep_button.add_theme_color_override("font_color", Color("#FDF6E3"))
	sleep_button.add_theme_color_override("font_hover_color", Color("#FDF6E3"))
	sleep_button.add_theme_color_override("font_pressed_color", Color("#FDF6E3"))
	sleep_button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#C2410C"), Color("#92400E"), 2, 10, 8)
	)
	sleep_button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#9A3412"), Color("#7C2D12"), 2, 10, 8)
	)
	sleep_button.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#7C2D12"), Color("#7C2D12"), 2, 10, 8)
	)
	sleep_button.add_theme_stylebox_override(
		"focus", _panel_style(Color("#9A3412"), Color("#7C2D12"), 2, 10, 8)
	)
	content.add_child(sleep_button)
	action_buttons.append(sleep_button)


func _add_summary_stat(
	grid: GridContainer,
	title: String,
	value: String,
	delta_value: int,
	is_stress: bool = false
) -> void:
	var card := PanelContainer.new()
	card.custom_minimum_size.y = 44
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#E6D5B8"), 1, 7, 6)
	)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	grid.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 1)
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_child(content)
	var title_label := Label.new()
	title_label.text = title.to_upper()
	title_label.add_theme_font_size_override("font_size", 10)
	title_label.add_theme_color_override("font_color", Color("#765A45"))
	title_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(title_label)
	var value_label := Label.new()
	value_label.text = value
	value_label.add_theme_font_size_override("font_size", 16)
	value_label.add_theme_font_override("font", _make_bold_ui_font())
	var is_positive := delta_value >= 0
	if is_stress:
		is_positive = delta_value <= 0
	var value_color := Color("#15803D") if is_positive else Color("#B91C1C")
	if delta_value == 0:
		value_color = Color("#2D1B14")
	value_label.add_theme_color_override("font_color", value_color)
	value_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(value_label)


func _get_daily_grade(score_delta: int, stress: int, stamina: int) -> Dictionary:
	if stress >= 95:
		return {
			"label": "GRADE D • KRITIS BURNOUT!",
			"fill": Color("#FEE2E2"),
			"border": Color("#B91C1C"),
			"text": Color("#7F1D1D"),
		}
	if stress >= 80 or stamina < 20:
		return {
			"label": "GRADE C • RAWAN LELAH",
			"fill": Color("#FFEDD5"),
			"border": Color("#C2410C"),
			"text": Color("#7C2D12"),
		}
	if score_delta >= 25 and stress < 60:
		return {
			"label": "GRADE S • SUPER AMBIS!",
			"fill": Color("#FEF3C7"),
			"border": Color("#15803D"),
			"text": Color("#14532D"),
		}
	if score_delta >= 15 and stress < 75:
		return {
			"label": "GRADE A • PRODUKTIF",
			"fill": Color("#DCFCE7"),
			"border": Color("#15803D"),
			"text": Color("#14532D"),
		}
	return {
		"label": "GRADE B • CUKUP STABIL",
		"fill": Color("#DBEAFE"),
		"border": Color("#1D4ED8"),
		"text": Color("#1E3A8A"),
	}


func _add_timeline_entry(container: VBoxContainer, entry: Dictionary) -> void:
	var category := str(entry.get("category", "sleep"))
	var style := _get_timeline_category_style(category)
	var style_fill: Color = style["fill"]
	var style_border: Color = style["border"]
	var style_text: Color = style["text"]
	var item := PanelContainer.new()
	item.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	item.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#E6D5B8"), 1, 7, 6)
	)
	item.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(item)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 7)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	item.add_child(row)
	var time_label := Label.new()
	time_label.text = str(entry.get("time", ""))
	time_label.custom_minimum_size.x = 68
	time_label.add_theme_font_size_override("font_size", 10)
	time_label.add_theme_color_override("font_color", Color("#6B5140"))
	time_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	time_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(time_label)
	var category_badge := PanelContainer.new()
	category_badge.add_theme_stylebox_override(
		"panel", _panel_style(style_fill, style_border, 1, 6, 5)
	)
	category_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(category_badge)
	var category_label := Label.new()
	category_label.text = str(style["label"])
	category_label.add_theme_font_size_override("font_size", 9)
	category_label.add_theme_font_override("font", _make_bold_ui_font())
	category_label.add_theme_color_override("font_color", style_text)
	category_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	category_badge.add_child(category_label)
	var description := VBoxContainer.new()
	description.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	description.add_theme_constant_override("separation", 1)
	description.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(description)
	var action_title := Label.new()
	action_title.text = _display_compatible_action_text(
		str(entry.get("title", "Aktivitas"))
	)
	action_title.add_theme_font_size_override("font_size", 11)
	action_title.add_theme_font_override("font", _make_bold_ui_font())
	action_title.add_theme_color_override("font_color", Color("#2D1B14"))
	action_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	description.add_child(action_title)
	var detail_label := Label.new()
	detail_label.text = _display_compatible_action_text(
		str(entry.get("details", ""))
	)
	detail_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail_label.add_theme_font_size_override("font_size", 10)
	detail_label.add_theme_color_override("font_color", Color("#765A45"))
	detail_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	description.add_child(detail_label)


func _get_timeline_category_style(category: String) -> Dictionary:
	match category:
		"book":
			return {
				"label": "BELAJAR",
				"fill": Color("#DCFCE7"),
				"border": Color("#15803D"),
				"text": Color("#14532D"),
			}
		"muscle":
			return {
				"label": "OLAHRAGA",
				"fill": Color("#FEE2E2"),
				"border": Color("#B91C1C"),
				"text": Color("#7F1D1D"),
			}
		"coin":
			return {
				"label": "KERJA",
				"fill": Color("#FEF3C7"),
				"border": Color("#B45309"),
				"text": Color("#78350F"),
			}
		_:
			return {
				"label": "ISTIRAHAT",
				"fill": Color("#DBEAFE"),
				"border": Color("#1D4ED8"),
				"text": Color("#1E3A8A"),
			}


func _get_mentor_feedback(delta: Dictionary) -> String:
	var score_delta := int(delta.get("skor", 0))
	var stamina_delta := int(delta.get("stamina", 0))
	if GameData.stress >= 75:
		return "Stresmu sudah tinggi. Prioritaskan tidur dan jeda pemulihan sebelum menambah beban belajar."
	if GameData.stamina < 25 or stamina_delta <= -30:
		return "Stamina terkuras cukup banyak. Sisipkan istirahat agar besok tetap fokus dan produktif."
	if score_delta >= 15:
		return "Kenaikan Skor TO-mu solid hari ini. Pertahankan ritme belajar yang konsisten, bukan sekadar memaksa diri."
	if int(delta.get("stress", 0)) >= 15:
		return "Beban mental hari ini berat. Seimbangkan target akademik dengan aktivitas pemulihan."
	return "Hari yang stabil adalah fondasi progres besar. Jaga stamina, fokus, dan ritme belajar untuk besok."


func _make_action_button(
	action: Dictionary,
	callback: Callable,
	minimum_size: Vector2
) -> Button:
	var title_text := _short_action_title(str(action["title"]))
	var details := str(action["tooltip_text"])
	var icon_kind := str(action["icon"])
	var subtest_code := str(action.get("subtest_code", ""))
	var palette := _get_action_palette(icon_kind)
	var normal_color: Color = palette["normal"]
	var hover_color: Color = palette["hover"]
	var pressed_color: Color = palette["pressed"]
	var border_color: Color = palette["border"]
	var text_color: Color = palette["text"]
	var subtest_color := Color.TRANSPARENT
	if icon_kind == "book":
		subtest_color = Color(str(
			GameData.SUBTEST_INFO.get(subtest_code, {}).get("color", "#15803D")
		))
	var button := _make_choice_button("", callback, minimum_size, normal_color)
	button.add_theme_stylebox_override(
		"normal",
		_action_button_style(normal_color, border_color, icon_kind == "book", subtest_code)
	)
	button.add_theme_stylebox_override(
		"hover",
		_action_button_style(hover_color, border_color, icon_kind == "book", subtest_code)
	)
	button.add_theme_stylebox_override(
		"pressed",
		_action_button_style(pressed_color, border_color, icon_kind == "book", subtest_code)
	)
	button.add_theme_stylebox_override(
		"focus",
		_action_button_style(hover_color, border_color, icon_kind == "book", subtest_code)
	)
	button.add_theme_color_override("font_color", text_color)
	button.add_theme_color_override("font_hover_color", text_color)
	button.add_theme_color_override("font_pressed_color", text_color)
	button.add_theme_color_override("font_focus_color", text_color)
	button.tooltip_text = details

	var margins := MarginContainer.new()
	margins.set_anchors_preset(Control.PRESET_FULL_RECT)
	margins.add_theme_constant_override("margin_left", 10)
	margins.add_theme_constant_override("margin_right", 10)
	var vertical_margin := 5 if icon_kind == "book" else 8
	margins.add_theme_constant_override("margin_top", vertical_margin)
	margins.add_theme_constant_override("margin_bottom", vertical_margin)
	margins.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.add_child(margins)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margins.add_child(row)

	var icon_path := "res://assets/icons/icon_%s.png" % icon_kind
	if ResourceLoader.exists(icon_path):
		var icon := TextureRect.new()
		icon.texture = load(icon_path) as Texture2D
		icon.custom_minimum_size = Vector2(44, 44)
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(icon)
	else:
		var icon := ActionPlaceholderIcon.new()
		icon.icon_kind = icon_kind
		icon.custom_minimum_size = Vector2(44, 44)
		icon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(icon)

	var text_column := VBoxContainer.new()
	text_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text_column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	text_column.alignment = BoxContainer.ALIGNMENT_CENTER
	text_column.add_theme_constant_override(
		"separation", 4 if icon_kind == "book" else 5
	)
	text_column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(text_column)

	var title_row := HBoxContainer.new()
	title_row.add_theme_constant_override("separation", 3 if icon_kind == "book" else 6)
	title_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text_column.add_child(title_row)

	var title := Label.new()
	title.text = title_text
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	title.custom_minimum_size.x = 0
	title.clip_text = true
	title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	title.add_theme_font_size_override("font_size", 16 if icon_kind == "book" else 18)
	title.add_theme_font_override("font", _make_bold_ui_font())
	title.add_theme_color_override("font_color", text_color)
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title_row.add_child(title)
	if icon_kind == "book" and not subtest_code.is_empty():
		var subtest_badge := PanelContainer.new()
		subtest_badge.size_flags_horizontal = Control.SIZE_SHRINK_END
		subtest_badge.add_theme_stylebox_override(
			"panel",
			_panel_style(subtest_color, Color("#FDF6E3"), 1, 6, 3)
		)
		subtest_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
		title_row.add_child(subtest_badge)
		var subtest_label := Label.new()
		subtest_label.text = subtest_code
		subtest_label.add_theme_font_size_override("font_size", 10)
		subtest_label.add_theme_font_override("font", _make_bold_ui_font())
		subtest_label.add_theme_color_override("font_color", Color("#FFFFFF"))
		subtest_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		subtest_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		subtest_badge.add_child(subtest_label)
	if icon_kind != "sleep":
		var level := int(action["level"])
		var level_badge := PanelContainer.new()
		level_badge.size_flags_horizontal = Control.SIZE_SHRINK_END
		level_badge.add_theme_stylebox_override(
			"panel",
			_panel_style(Color("#2D1B14"), border_color, 1, 7, 3)
		)
		level_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
		title_row.add_child(level_badge)
		var level_label := Label.new()
		level_label.text = "Lv. 10 MAX" if level >= 10 else "Lv. %d" % level
		level_label.add_theme_font_size_override("font_size", 11)
		level_label.add_theme_color_override("font_color", Color("#FFFBEB"))
		level_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		level_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		level_badge.add_child(level_label)

	if icon_kind == "book" and not subtest_code.is_empty():
		var topic_label := Label.new()
		topic_label.text = str(action.get("subtest_topic", ""))
		topic_label.custom_minimum_size.y = 15
		topic_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		topic_label.clip_text = true
		topic_label.autowrap_mode = TextServer.AUTOWRAP_OFF
		topic_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		topic_label.add_theme_font_size_override("font_size", 11)
		topic_label.add_theme_color_override("font_color", Color("#5C4033"))
		topic_label.tooltip_text = str(action.get("subtest_topic", ""))
		topic_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		text_column.add_child(topic_label)

	var reward_badge := PanelContainer.new()
	reward_badge.custom_minimum_size = Vector2(110, 24)
	reward_badge.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	var reward_fill := pressed_color
	var reward_border := border_color
	if icon_kind == "book" and not subtest_code.is_empty():
		reward_fill = pressed_color.lerp(subtest_color, 0.12)
		reward_border = subtest_color
	reward_badge.add_theme_stylebox_override(
		"panel",
		_panel_style(
			reward_fill, reward_border, 1, 7, 3 if icon_kind == "book" else 6
		)
	)
	reward_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text_column.add_child(reward_badge)
	var reward_label := Label.new()
	reward_label.text = _primary_reward_text(action)
	reward_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	reward_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	reward_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	reward_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reward_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	reward_label.add_theme_font_size_override("font_size", 13)
	reward_label.add_theme_font_override("font", _make_bold_ui_font())
	reward_label.add_theme_color_override("font_color", text_color)
	reward_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reward_badge.add_child(reward_label)

	if icon_kind != "sleep":
		var progress_bar := ProgressBar.new()
		progress_bar.custom_minimum_size = Vector2(0, 8)
		progress_bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		progress_bar.show_percentage = false
		var skill_level := int(action["level"])
		var current_exp := GameData.get_skill_exp(icon_kind)
		var required_exp := GameData.get_skill_exp_required(icon_kind)
		if icon_kind == "book" and not subtest_code.is_empty():
			skill_level = GameData.get_subtest_level(subtest_code)
			current_exp = GameData.get_subtest_exp(subtest_code)
			required_exp = GameData.get_subtest_exp_required(subtest_code)
		if skill_level >= 10:
			progress_bar.max_value = 100.0
			progress_bar.value = 100.0
			progress_bar.tooltip_text = "Lv. 10 • EXP: MAX / MAX"
		else:
			progress_bar.max_value = maxf(
				1.0, float(required_exp)
			)
			progress_bar.value = float(current_exp)
			progress_bar.tooltip_text = "Lv. %d • EXP: %d / %d" % [
				skill_level, current_exp, required_exp
			]
		progress_bar.add_theme_stylebox_override(
			"background", _panel_style(normal_color, border_color, 1, 4, 0)
		)
		progress_bar.add_theme_stylebox_override(
			"fill", _panel_style(border_color, border_color, 0, 4, 0)
		)
		progress_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		text_column.add_child(progress_bar)
	return button


func _make_bold_ui_font() -> FontVariation:
	var font := FontVariation.new()
	font.base_font = ThemeDB.fallback_font
	font.variation_embolden = 1.0
	return font


func _display_compatible_action_text(text: String) -> String:
	return text.replace("PART-TIME BARISTA", "PART-TIME TOKO SERBA ADA")


func _short_action_title(title: String) -> String:
	var display_title := _display_compatible_action_text(title)
	match display_title:
		"TIDUR DI KELAS":
			return "TIDUR"
		"JOKI PR TEMAN":
			return "JOKI PR"
		"BERSIH-BERSIH GYM":
			return "BERSIH GYM"
		"TIDURAN DI TAMAN":
			return "TIDURAN"
		"BACA FLASHCARD":
			return "FLASHCARD"
		"BELAJAR DI CAFE":
			return "BELAJAR CAFE"
		"PART-TIME TOKO SERBA ADA":
			return "TOKO SERBA ADA"
		"KERJA PARUH WAKTU":
			return "PART-TIME"
		"BANTU ADMIN BIMBEL":
			return "BANTU ADMIN"
		"JOGGING SORE":
			return "JOGGING"
		"ISTIRAHAT HALTE":
			return "ISTIRAHAT"
		_:
			return title


func _primary_reward_text(action: Dictionary) -> String:
	var icon_kind := str(action["icon"])
	var stamina_delta := int(action["stamina_delta"])
	var stress_delta := int(action["stress_delta"])
	match icon_kind:
		"book":
			var subtest_code := str(action.get("subtest_code", "PU"))
			return "+%d ~ %d %s" % [
				int(action.get("min_gain", 1)),
				int(action.get("max_gain", 1)),
				subtest_code,
			]
		"coin":
			return "%s • %s Stress" % [
				_format_money_delta(int(action["money_delta"])),
				_format_signed(stress_delta),
			]
		"muscle":
			return "%s Stamina • %s Stress" % [
				_format_signed(stamina_delta),
				_format_signed(stress_delta),
			]
		"sleep":
			return "%s Stamina • %s Stress" % [
				_format_signed(stamina_delta),
				_format_signed(stress_delta),
			]
		_:
			return str(action["details"])


func _get_action_palette(icon_kind: String) -> Dictionary:
	match icon_kind:
		"book":
			return {
				"normal": Color("#ECFDF5"),
				"hover": Color("#D1FAE5"),
				"pressed": Color("#A7F3D0"),
				"border": Color("#15803D"),
				"text": Color("#14532D"),
			}
		"muscle":
			return {
				"normal": Color("#FEE2E2"),
				"hover": Color("#FECACA"),
				"pressed": Color("#FCA5A5"),
				"border": Color("#B91C1C"),
				"text": Color("#7F1D1D"),
			}
		"sleep":
			return {
				"normal": Color("#DBEAFE"),
				"hover": Color("#BFDBFE"),
				"pressed": Color("#93C5FD"),
				"border": Color("#1D4ED8"),
				"text": Color("#1E3A8A"),
			}
		"coin":
			return {
				"normal": Color("#FEF3C7"),
				"hover": Color("#FDE68A"),
				"pressed": Color("#FCD34D"),
				"border": Color("#B45309"),
				"text": Color("#78350F"),
			}
		_:
			return {
				"normal": Color("#FFFBEB"),
				"hover": Color("#FDE68A"),
				"pressed": Color("#D6A53B"),
				"border": Color("#92400E"),
				"text": Color("#3E2723"),
			}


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


func _add_location_background(
	stage: Control, location: String, fallback_color: Color
) -> bool:
	var texture_path := ""
	match location:
		"kelas":
			texture_path = "res://assets/backgrounds/Kelas_MC.jpeg"
		"kamar_tidur":
			texture_path = (
				"res://assets/backgrounds/Kamar_MC_Sore.jpeg"
				if GameData.current_hour < 17
				else "res://assets/backgrounds/Kamar_MC.jpeg"
			)
		"taman_gym":
			if GameData.gym_membership_days_left <= 0:
				texture_path = (
					"res://assets/backgrounds/Taman_Olahraga.jpeg"
					if GameData.current_hour < 17
					else "res://assets/backgrounds/Taman_Olahraga_Malam.jpeg"
				)
			elif GameData.gym_membership_tier == "premium":
				texture_path = (
					"res://assets/backgrounds/Gym_Modern.jpeg"
					if GameData.current_hour < 17
					else "res://assets/backgrounds/Gym_Modern_Malam.jpeg"
				)
			else:
				texture_path = (
					"res://assets/backgrounds/Gym_Majapahit.jpeg"
					if GameData.current_hour < 17
					else "res://assets/backgrounds/Gym_Majapahit_Malam.jpeg"
				)
		"cafe", "jalan_raya":
			texture_path = (
				"res://assets/backgrounds/Tempat_Kerja.jpeg"
				if GameData.current_hour < 17
				else "res://assets/backgrounds/Tempat_Kerja_Malam.jpeg"
			)
		"bimbel":
			var provider_assets: Dictionary = BIMBEL_PROVIDER_ASSETS[
				_get_bimbel_provider_id()
			]
			texture_path = str(
				provider_assets["night_background"]
				if GameData.current_hour >= 17
				else provider_assets["day_background"]
			)
		_:
			_clear_location_background()
			_add_full_background(stage, fallback_color)
			return false

	var texture: Texture2D = null
	if ResourceLoader.exists(texture_path):
		texture = load(texture_path) as Texture2D
	if texture == null:
		push_warning("Location background could not be loaded: %s" % texture_path)
		_clear_location_background()
		_add_full_background(stage, fallback_color)
		return false

	location_background_rect.texture = texture
	location_background_rect.visible = true
	location_background_scrim.color = (
		Color("#FDF6E3", 0.12)
		if location == "kelas"
		else Color("#2D1B14", 0.12)
	)
	location_background_scrim.visible = true
	return true


func _get_bimbel_provider_id() -> String:
	if GameData.get_active_bimbel_option().is_empty():
		if GameData.bimbel_days_left > 0 and not GameData.active_bimbel_id.is_empty():
			push_warning(
				"Unresolved active bimbel provider key: %s"
				% GameData.active_bimbel_id
			)
		return "ruang_belajar"

	match GameData.active_bimbel_id:
		"ruangbelajar", "ruang_belajar":
			return "ruang_belajar"
		"ganeshapro", "ganesha_pro":
			return "ganesha_pro"
		"intensif":
			return "intensif"
		_:
			push_warning(
				"Unresolved active bimbel provider key: %s"
				% GameData.active_bimbel_id
			)
			return "ruang_belajar"


func _add_bimbel_provider_logo(stage: Control) -> void:
	var provider_assets: Dictionary = BIMBEL_PROVIDER_ASSETS[
		_get_bimbel_provider_id()
	]
	var logo_path := str(provider_assets["logo"])
	if not ResourceLoader.exists(logo_path):
		push_warning("Bimbel provider logo is missing: %s" % logo_path)
		return
	var logo_texture := load(logo_path) as Texture2D
	if logo_texture == null:
		push_warning("Bimbel provider logo could not be loaded: %s" % logo_path)
		return

	var logo := TextureRect.new()
	logo.position = Vector2(24, 16)
	logo.size = Vector2(176, 76)
	logo.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	logo.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	logo.texture = logo_texture
	stage.add_child(logo)


func _is_bimbel_subscription_required() -> bool:
	return (
		GameData.current_day >= 14
		and GameData.get_active_bimbel_option().is_empty()
	)


func _clear_location_background() -> void:
	if is_instance_valid(location_background_rect):
		location_background_rect.texture = null
		location_background_rect.visible = false
	if is_instance_valid(location_background_scrim):
		location_background_scrim.visible = false


func _daily_activity_text() -> String:
	var events: Array = GameData.daily_delta.get("events", [])
	if events.is_empty():
		return "Aktivitas:\nBelum ada catatan."

	var event_lines := ""
	for event in events:
		if not event_lines.is_empty():
			event_lines += "\n"
		event_lines += "• " + _display_compatible_action_text(str(event))
	return "Aktivitas:\n" + event_lines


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


func _action_button_style(
	fill: Color,
	fallback_border: Color,
	is_book: bool,
	subtest_code: String
) -> StyleBoxFlat:
	var style := _panel_style(fill, fallback_border, 2, 10, 8)
	if is_book:
		var sub_color := Color(str(
			GameData.SUBTEST_INFO.get(subtest_code, {}).get("color", "#15803D")
		))
		style.border_width_left = 4
		style.border_width_top = 4
		style.border_width_right = 4
		style.border_width_bottom = 4
		style.border_color = sub_color
		style.border_blend = false
	return style


func _update_ui() -> void:
	var visible_day: int = mini(GameData.current_day, GameData.max_days)
	var remaining: int = maxi(0, GameData.max_days - visible_day)
	day_label.text = "HARI KE-%d / %d (H-%d MENUJU UTBK)" % [
		visible_day,
		GameData.max_days,
		remaining,
	]
	var session_names: Array[String] = ["PAGI (KELAS)", "SIANG-SORE", "MALAM"]
	var session_index: int = GameData.get_session_index()
	clock_label.text = "%s • %s" % [GameData.get_time_string(), session_names[session_index]]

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
		target_name = "%s • %s" % [
			first_major["ptn"],
			first_major["prodi"],
		]
	target_label.text = "TARGET MAJOR: %s" % target_name

	stamina_value_label.text = "STAMINA: %d / %d" % [GameData.stamina, GameData.MAX_STAMINA]
	stamina_bar.max_value = GameData.MAX_STAMINA
	stamina_bar.value = GameData.stamina
	focus_value_label.text = "FOKUS: %d%%" % GameData.fokus
	focus_bar.max_value = 100
	focus_bar.value = GameData.fokus
	stress_value_label.text = "STRESS: %d%%" % GameData.stress
	stress_bar.max_value = 100
	stress_bar.value = GameData.stress

	money_label.text = "UANG: Rp %s" % _format_money(GameData.uang_saku)
	score_label.visible = session_index != 2
	if score_label.visible:
		var prediction := GameData.get_overall_prediction_range()
		score_label.text = "EST. TERENDAH: %d ~ 1000\nRincian 7 Subtes" % [
			prediction.x,
		]
	_apply_player_portrait_mood()
	_update_mc_expression()


func _refresh_ui() -> void:
	if _story_lock_active:
		return
	_update_ui()
	_build_session_stage()


func _refresh_ui_and_check_story_event(include_daytime: bool = true) -> void:
	if _story_lock_active:
		_story_event_check_pending = true
		_story_event_check_include_daytime = (
			_story_event_check_include_daytime or include_daytime
		)
		return
	if _has_eligible_story_event():
		_maybe_trigger_story_event(include_daytime)
		if _story_lock_active:
			return
		_refresh_ui()
		return
	_refresh_ui()
	_maybe_trigger_story_event(include_daytime)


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
	var breaking_news := "[BREAKING] %s baru saja beraksi: %s" % [
		player_name,
		message,
	]
	_queue_breaking_news(breaking_news)


func _queue_breaking_news(message: String) -> void:
	while breaking_news_queue.size() >= 3:
		breaking_news_queue.pop_front()
	breaking_news_queue.append(message)


func _process(delta: float) -> void:
	if is_instance_valid(player_portrait):
		_portrait_time += delta
		player_portrait.position.y = _portrait_base_y + sin(_portrait_time * 1.6) * 2.0
	if news_label == null or news_clip_container == null:
		return
	if _marquee_needs_reset:
		_reset_marquee_position()
		return

	news_label.position.x -= 80.0 * delta
	if news_label.position.x + news_label.size.x < 0.0:
		_set_marquee_message(_get_next_news_message())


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


func _get_next_news_message() -> String:
	if not breaking_news_queue.is_empty():
		return breaking_news_queue.pop_front()
	return _pick_weighted_news()


func _maybe_trigger_story_event(include_daytime: bool = true) -> bool:
	if _story_lock_active:
		_story_event_check_pending = true
		_story_event_check_include_daytime = (
			_story_event_check_include_daytime or include_daytime
		)
		return true
	if not is_instance_valid(story_dialog_ui):
		push_warning("Story event check skipped because the dialogue UI is unavailable.")
		return false

	var dialog_control := story_dialog_ui as Control
	if dialog_control != null and dialog_control.visible:
		_enter_story_focus()
		_story_event_check_pending = true
		_story_event_check_include_daytime = (
			_story_event_check_include_daytime or include_daytime
		)
		return true

	var event_data := StoryEvents.get_event_for_day(GameData.current_day)
	if (
		not event_data.is_empty()
		and GameData.current_hour >= int(event_data.get("trigger_hour", 0))
	):
		_enter_story_focus()
		_apply_story_event_background(event_data)
		GameData.daily_delta["events"].append(
			"EVENT / STORY: " + str(event_data.get("title", ""))
		)
		_set_news("EVENT / STORY: " + str(event_data.get("title", "")))
		story_dialog_ui.call("start_event", event_data)
		return true

	if not include_daytime:
		return false
	if not DAYTIME_STORY_EVENTS.has(GameData.current_hour):
		return false
	if randi_range(1, 100) > 35:
		return false

	var story := str(DAYTIME_STORY_EVENTS[GameData.current_hour])
	GameData.daily_delta["events"].append("EVENT / STORY: " + story)
	_set_news("EVENT / STORY: " + story)
	_show_modal(
		"EVENT / STORY",
		story,
		[{"text": "LANJUTKAN HARI", "callback": Callable()}]
	)
	return true


func _start_day_one_prologue() -> void:
	if (
		GameData.current_day != 1
		or StoryEvents.triggered_events.has("day_1_prologue")
	):
		return
	_maybe_trigger_story_event()


func _has_eligible_story_event() -> bool:
	var event_data := StoryEvents.get_event_for_day(GameData.current_day)
	return (
		not event_data.is_empty()
		and GameData.current_hour >= int(event_data.get("trigger_hour", 0))
	)


func _on_location_action(action: Dictionary) -> void:
	if _game_over or _story_lock_active or GameData.get_session_index() == 2:
		return

	var money_delta := int(action["money_delta"])
	if money_delta < 0 and GameData.uang_saku < absi(money_delta):
		_set_news("Uang saku belum cukup untuk kegiatan ini.")
		return
	for button in action_buttons:
		if is_instance_valid(button):
			button.disabled = true

	var category := str(action["icon"])
	var message := _display_compatible_action_text(str(action["log"]))
	var score_gain := int(action["score_delta"])
	var daily_score_delta := score_gain
	var recorded_score_delta := score_gain
	var timeline_title := _display_compatible_action_text(str(action["title"]))
	var timeline_details := str(action["details"])
	if category == "book":
		score_gain = randi_range(
			int(action.get("min_gain", 1)),
			int(action.get("max_gain", 1))
		)
		var subtest_code := str(action.get("subtest_code", "PU"))
		var topic_level := clampi(
			int(action.get("topic_level", action.get("level", GameData.get_subtest_level(subtest_code)))),
			0,
			10
		)
		var topic_name := str(
			action.get("subtest_topic", GameData.get_subtest_topic(subtest_code, topic_level))
		)
		var previous_score := GameData.skor_to
		var training_result: Dictionary = GameData.train_subtest(subtest_code, score_gain)
		if training_result.is_empty():
			for button in action_buttons:
				if is_instance_valid(button):
					button.disabled = false
			return
		score_gain = int(training_result["gain"])
		daily_score_delta = GameData.skor_to - previous_score
		message = "[%s • Lv. %d: %s] %s: +%d poin %s! (Estimasi terendah: %d ~ 1000)" % [
			subtest_code,
			topic_level,
			topic_name,
			str(action["title"]),
			score_gain,
			subtest_code,
			int(training_result["min"]),
		]
		timeline_title = "[%s] %s • %s" % [
			subtest_code,
			str(action["title"]),
			topic_name,
		]
		timeline_details = "Lv. %d • +%d poin %s! • Estimasi terendah: %d ~ 1000" % [
			topic_level,
			score_gain,
			subtest_code,
			int(training_result["min"]),
		]

	_mc_study_session_active = category == "book"
	var timeline: Array = GameData.daily_delta.get("timeline", [])
	timeline.append({
		"time": GameData.get_time_string(),
		"category": category,
		"title": timeline_title,
		"details": timeline_details,
	})
	GameData.daily_delta["timeline"] = timeline
	if category == "book":
		var daily_logs: Array = GameData.daily_delta.get("daily_logs", [])
		daily_logs.append(message)
		GameData.daily_delta["daily_logs"] = daily_logs
	GameData.record_daily_change(
		0 if category == "book" else recorded_score_delta,
		int(action["stamina_delta"]),
		int(action["max_stamina_delta"]),
		int(action["focus_delta"]),
		int(action["stress_delta"]),
		money_delta,
		message
	)
	if category == "book":
		GameData.daily_delta["skor"] += daily_score_delta
		_queue_breaking_news(message)
	else:
		_set_news(message)
	var leveled_up := false
	var progress_name := ""
	var progress_level := 0
	if category == "book":
		var trained_subtest := str(action.get("subtest_code", ""))
		if not trained_subtest.is_empty():
			leveled_up = GameData.add_subtest_exp(trained_subtest, 10)
			progress_name = "Subtes %s" % trained_subtest
			progress_level = GameData.get_subtest_level(trained_subtest)
	elif category != "sleep":
		leveled_up = GameData.add_skill_exp(category, 10)
		progress_name = _skill_display_name(category)
		progress_level = GameData.get_skill_level(category)
	if leveled_up:
		var announcement := ""
		if category == "book":
			announcement = "[LEVEL UP!] %s naik ke Lv. %d!" % [
				progress_name,
				progress_level,
			]
		else:
			announcement = "[LEVEL UP!] Skill %s naik ke Lv. %d! Output makin mantap & hemat tenaga!" % [
				progress_name,
				progress_level,
			]
		_queue_breaking_news(announcement)
	if _is_burnout():
		_trigger_burnout()
		return

	GameData.current_hour += 1
	if GameData.current_hour == 13:
		_mc_study_session_active = false
		awaiting_after_school_choice = true
	elif GameData.current_hour >= 20:
		_mc_study_session_active = false
	call_deferred("_refresh_ui_and_check_story_event")


func _skill_display_name(category: String) -> String:
	match category:
		"book":
			return "Belajar"
		"muscle":
			return "Olahraga"
		"coin":
			return "Kerja"
		_:
			return category


func _on_sleep_next_day() -> void:
	if (
		_sleep_transition_active
		or _game_over
		or _story_lock_active
		or GameData.get_session_index() != 2
	):
		return
	if not _is_burnout() and _maybe_trigger_story_event():
		return
	for button in action_buttons:
		if is_instance_valid(button):
			button.disabled = true
	if _is_burnout():
		_trigger_burnout()
		return

	_sleep_transition_active = true
	sleep_transition_overlay.color = Color(0.03, 0.02, 0.02, 0.0)
	sleep_transition_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	sleep_transition_overlay.visible = true
	sleep_transition_title.modulate.a = 0.0
	sleep_transition_subtitle.modulate.a = 0.0

	var blackout := create_tween()
	blackout.set_trans(Tween.TRANS_LINEAR)
	blackout.tween_property(sleep_transition_overlay, "color:a", 1.0, 0.08)
	await blackout.finished

	if GameData.current_day >= GameData.max_days:
		sleep_transition_overlay.visible = false
		sleep_transition_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_sleep_transition_active = false
		_show_endgame()
		return

	GameData.record_daily_change(
		0, 35, 0, 0, -18, 0, "Tidur malam: Stamina +35, Stress -18."
	)
	GameData.advance_subscription_days(1)
	GameData.current_day += 1
	GameData.reset_daily_delta()
	GameData.current_hour = 7
	_mc_study_session_active = false
	current_location = "kelas"
	awaiting_after_school_choice = false
	afternoon_destination = ""
	call_deferred("_refresh_ui")
	await get_tree().process_frame

	var remaining_days := maxi(0, GameData.max_days - GameData.current_day)
	sleep_transition_title.text = "Hari Ke-%d" % GameData.current_day
	sleep_transition_subtitle.text = "H-%d Menuju UTBK • 07:00 WIB" % remaining_days
	var reveal := create_tween()
	reveal.set_parallel(true)
	reveal.set_trans(Tween.TRANS_QUAD)
	reveal.set_ease(Tween.EASE_OUT)
	reveal.tween_property(sleep_transition_title, "modulate:a", 1.0, 0.35)
	reveal.tween_property(sleep_transition_subtitle, "modulate:a", 1.0, 0.35)
	await reveal.finished
	await get_tree().create_timer(1.1).timeout

	var fade_back := create_tween()
	fade_back.set_parallel(true)
	fade_back.set_trans(Tween.TRANS_SINE)
	fade_back.set_ease(Tween.EASE_IN_OUT)
	fade_back.tween_property(sleep_transition_title, "modulate:a", 0.0, 0.85)
	fade_back.tween_property(sleep_transition_subtitle, "modulate:a", 0.0, 0.85)
	fade_back.tween_property(sleep_transition_overlay, "color:a", 0.0, 0.85)
	await fade_back.finished

	sleep_transition_overlay.visible = false
	sleep_transition_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_sleep_transition_active = false
	_finish_sleep_transition()


func _finish_sleep_transition() -> void:
	if GameData.current_day > GameData.max_days:
		_show_endgame()
	else:
		_set_news("Hari baru dimulai pukul 07:00 WIB. Semangat menjalani sesi pagi!")


func _is_burnout() -> bool:
	return GameData.stamina <= 0 or GameData.stress >= 100


func _trigger_burnout() -> void:
	if _story_lock_active:
		return
	var recovered_stamina := mini(50, GameData.MAX_STAMINA)
	GameData.record_daily_change(
		0,
		recovered_stamina - GameData.stamina,
		0,
		0,
		40 - GameData.stress,
		0,
		"BURNOUT / SAKIT! Sisa aktivitas hari ini dibatalkan."
	)
	GameData.current_hour = 20
	_mc_study_session_active = false
	current_location = "kelas"
	awaiting_after_school_choice = false
	afternoon_destination = ""
	_set_news("BURNOUT / SAKIT! Sisa aktivitas hari ini dibatalkan.")
	call_deferred("_refresh_ui_and_check_story_event")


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
	if modal_overlay != null and is_instance_valid(modal_overlay):
		modal_overlay.queue_free()

	modal_overlay = Control.new()
	modal_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	modal_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	modal_overlay.z_index = 20
	add_child(modal_overlay)

	var backdrop := ColorRect.new()
	backdrop.color = Color(0.0, 0.0, 0.0, 0.62)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	modal_overlay.add_child(backdrop)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	modal_overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size.x = 560
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#92400E"), 2, 14, 20)
	)
	center.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	panel.add_child(content)

	var title := Label.new()
	title.text = "PILIHAN PRODI SNBT"
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_font_override("font", _make_bold_ui_font())
	title.add_theme_color_override("font_color", Color("#2D1B14"))
	content.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "%d/4 slot terisi" % mini(GameData.selected_majors.size(), 4)
	subtitle.add_theme_font_size_override("font_size", 13)
	subtitle.add_theme_color_override("font_color", Color("#5C4033"))
	content.add_child(subtitle)

	var divider := ColorRect.new()
	divider.color = Color("#92400E")
	divider.custom_minimum_size = Vector2(0, 2)
	divider.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(divider)

	var choices := VBoxContainer.new()
	choices.add_theme_constant_override("separation", 9)
	content.add_child(choices)

	if GameData.selected_majors.is_empty():
		var empty_state := Label.new()
		empty_state.text = "Belum ada pilihan prodi yang dikunci.\nKembali ke menu setup untuk memilih prodi."
		empty_state.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_state.add_theme_font_size_override("font_size", 15)
		empty_state.add_theme_color_override("font_color", Color("#5C4033"))
		choices.add_child(empty_state)
	else:
		for major in GameData.selected_majors:
			var choice_card := PanelContainer.new()
			choice_card.custom_minimum_size.y = 68
			choice_card.add_theme_stylebox_override(
				"panel",
				_panel_style(Color("#FAF0D7"), Color("#92400E"), 1, 10, 10)
			)
			choices.add_child(choice_card)

			var card_row := HBoxContainer.new()
			card_row.add_theme_constant_override("separation", 10)
			card_row.size_flags_vertical = Control.SIZE_EXPAND_FILL
			choice_card.add_child(card_row)

			var rank_badge := PanelContainer.new()
			rank_badge.custom_minimum_size = Vector2(36, 36)
			rank_badge.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			rank_badge.add_theme_stylebox_override(
				"panel",
				_panel_style(Color("#C2410C"), Color("#92400E"), 1, 8, 2)
			)
			card_row.add_child(rank_badge)

			var rank_label := Label.new()
			rank_label.text = str(major.get("rank", choices.get_child_count()))
			rank_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			rank_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			rank_label.add_theme_font_size_override("font_size", 16)
			rank_label.add_theme_font_override("font", _make_bold_ui_font())
			rank_label.add_theme_color_override("font_color", Color("#FDF6E3"))
			rank_badge.add_child(rank_label)

			var name_column := VBoxContainer.new()
			name_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			name_column.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			name_column.add_theme_constant_override("separation", 2)
			card_row.add_child(name_column)

			var program_label := Label.new()
			program_label.text = str(major.get("prodi", "Program studi"))
			program_label.clip_text = true
			program_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			program_label.add_theme_font_size_override("font_size", 15)
			program_label.add_theme_font_override("font", _make_bold_ui_font())
			program_label.add_theme_color_override("font_color", Color("#2D1B14"))
			name_column.add_child(program_label)

			var university_label := Label.new()
			university_label.text = str(major.get("ptn", "Perguruan tinggi"))
			university_label.clip_text = true
			university_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			university_label.add_theme_font_size_override("font_size", 12)
			university_label.add_theme_color_override("font_color", Color("#5C4033"))
			name_column.add_child(university_label)

			var badge_row := HBoxContainer.new()
			badge_row.add_theme_constant_override("separation", 6)
			badge_row.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			card_row.add_child(badge_row)

			var degree := str(major.get("degree", major.get("jenjang", "—")))
			badge_row.add_child(
				_make_major_detail_pill(
					degree,
					Color("#C2410C"),
					Color("#92400E"),
					Color("#FDF6E3"),
					42
				)
			)
			badge_row.add_child(
				_make_major_detail_pill(
					"PG %d" % int(major.get("passing_grade", 0)),
					Color("#FDF6E3"),
					Color("#92400E"),
					Color("#2D1B14"),
					78
				)
			)

	var close_button := Button.new()
	close_button.text = "TUTUP"
	close_button.custom_minimum_size = Vector2(140, 42)
	close_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	close_button.add_theme_font_size_override("font_size", 14)
	close_button.add_theme_font_override("font", _make_bold_ui_font())
	close_button.add_theme_color_override("font_color", Color("#FDF6E3"))
	close_button.add_theme_color_override("font_hover_color", Color("#FDF6E3"))
	close_button.add_theme_color_override("font_pressed_color", Color("#FDF6E3"))
	close_button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#C2410C"), Color("#92400E"), 2, 8, 6)
	)
	close_button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#A9340A"), Color("#92400E"), 2, 8, 6)
	)
	close_button.add_theme_stylebox_override(
		"pressed", _panel_style(Color("#92400E"), Color("#2D1B14"), 2, 8, 6)
	)
	close_button.pressed.connect(_dismiss_modal)
	content.add_child(close_button)


func _make_major_detail_pill(
	label_text: String,
	fill: Color,
	border: Color,
	text_color: Color,
	minimum_width: float
) -> PanelContainer:
	var pill := PanelContainer.new()
	pill.custom_minimum_size = Vector2(minimum_width, 28)
	pill.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	pill.add_theme_stylebox_override(
		"panel", _panel_style(fill, border, 1, 14, 5)
	)

	var label := Label.new()
	label.text = label_text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 12)
	label.add_theme_font_override("font", _make_bold_ui_font())
	label.add_theme_color_override("font_color", text_color)
	pill.add_child(label)
	return pill


func _open_subtest_report() -> void:
	if modal_overlay != null and is_instance_valid(modal_overlay):
		modal_overlay.queue_free()

	modal_overlay = Control.new()
	modal_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	modal_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	modal_overlay.z_index = 20
	add_child(modal_overlay)

	var backdrop := ColorRect.new()
	backdrop.color = Color(0.0, 0.0, 0.0, 0.62)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	modal_overlay.add_child(backdrop)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	modal_overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(760, 0)
	panel.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FDF6E3"), Color("#92400E"), 2, 14, 18)
	)
	center.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 8)
	panel.add_child(content)
	var heading := Label.new()
	heading.text = "RINCIAN 7 SUBTES UTBK-SNBT"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 22)
	heading.add_theme_font_override("font", _make_bold_ui_font())
	heading.add_theme_color_override("font_color", Color("#2D1B14"))
	content.add_child(heading)

	var overall_prediction := GameData.get_overall_prediction_range()
	var estimate_description := "Estimasi terendah keseluruhan: %d ~ 1000 • Bar menunjukkan skor saat ini." % [
		overall_prediction.x,
	]
	var target_label := Label.new()
	target_label.text = estimate_description
	target_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	target_label.add_theme_font_size_override("font_size", 12)
	target_label.add_theme_color_override("font_color", Color("#6B5140"))
	content.add_child(target_label)

	var report_scroll := ScrollContainer.new()
	report_scroll.custom_minimum_size.y = 390
	report_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	report_scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	content.add_child(report_scroll)
	var report_rows := VBoxContainer.new()
	report_rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	report_rows.add_theme_constant_override("separation", 5)
	report_rows.mouse_filter = Control.MOUSE_FILTER_IGNORE
	report_scroll.add_child(report_rows)
	for subtest_code in GameData.SUBTEST_INFO:
		var subtest_info: Dictionary = GameData.SUBTEST_INFO[subtest_code]
		_add_subtest_report_row(
			report_rows, str(subtest_code), subtest_info
		)

	var close_button := Button.new()
	close_button.text = "TUTUP"
	close_button.custom_minimum_size.y = 42
	close_button.add_theme_font_size_override("font_size", 14)
	close_button.add_theme_font_override("font", _make_bold_ui_font())
	close_button.add_theme_color_override("font_color", Color("#FFFBEB"))
	close_button.add_theme_stylebox_override(
		"normal", _panel_style(Color("#C2410C"), Color("#92400E"), 2, 8, 8)
	)
	close_button.add_theme_stylebox_override(
		"hover", _panel_style(Color("#9A3412"), Color("#7C2D12"), 2, 8, 8)
	)
	close_button.pressed.connect(_dismiss_modal)
	content.add_child(close_button)


func _add_subtest_report_row(
	container: VBoxContainer,
	subtest_code: String,
	subtest_info: Dictionary
) -> void:
	var signature_color := Color(str(subtest_info["color"]))
	var prediction := GameData.get_subtest_range(subtest_code)
	var score := clampi(
		int(GameData.subtest_scores.get(subtest_code, 0)),
		GameData.MIN_SUBTEST_SCORE,
		GameData.MAX_SUBTEST_SCORE
	)
	var level := GameData.get_subtest_level(subtest_code)
	var current_exp := GameData.get_subtest_exp(subtest_code)
	var required_exp := GameData.get_subtest_exp_required(subtest_code)
	var row := PanelContainer.new()
	row.custom_minimum_size.y = 56
	row.add_theme_stylebox_override(
		"panel",
		_panel_style(Color("#FFFBEB"), Color("#E6D5B8"), 1, 8, 7)
	)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(row)

	var row_content := VBoxContainer.new()
	row_content.add_theme_constant_override("separation", 3)
	row_content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(row_content)
	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 8)
	header.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row_content.add_child(header)

	var code_badge := PanelContainer.new()
	code_badge.custom_minimum_size = Vector2(44, 22)
	code_badge.add_theme_stylebox_override(
		"panel", _panel_style(signature_color, signature_color, 1, 6, 4)
	)
	code_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(code_badge)
	var code_label := Label.new()
	code_label.text = subtest_code
	code_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	code_label.add_theme_font_size_override("font_size", 11)
	code_label.add_theme_font_override("font", _make_bold_ui_font())
	code_label.add_theme_color_override("font_color", Color("#FFFFFF"))
	code_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	code_badge.add_child(code_label)

	var name_label := Label.new()
	name_label.text = str(subtest_info["name"])
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_label.add_theme_font_size_override("font_size", 13)
	name_label.add_theme_color_override("font_color", Color("#2D1B14"))
	name_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(name_label)
	var range_label := Label.new()
	range_label.text = "%d ~ 1000" % prediction.x
	range_label.custom_minimum_size.x = 112
	range_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	range_label.add_theme_font_size_override("font_size", 12)
	range_label.add_theme_font_override("font", _make_bold_ui_font())
	range_label.add_theme_color_override("font_color", Color("#2D1B14"))
	range_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(range_label)

	var score_label := Label.new()
	var exp_text := "MAX / MAX" if level >= 10 else "%d / %d" % [
		current_exp, required_exp
	]
	score_label.text = "Lv. %d • EXP: %s • Skor %d" % [
		level,
		exp_text,
		score,
	]
	score_label.add_theme_font_size_override("font_size", 10)
	score_label.add_theme_color_override("font_color", Color("#6B5140"))
	score_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row_content.add_child(score_label)
	var progress := ProgressBar.new()
	progress.custom_minimum_size = Vector2(0, 8)
	progress.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	progress.max_value = GameData.MAX_SUBTEST_SCORE
	progress.value = clampi(score, 0, GameData.MAX_SUBTEST_SCORE)
	progress.show_percentage = false
	progress.add_theme_stylebox_override(
		"background", _panel_style(Color("#EADCC0"), signature_color, 1, 4, 0)
	)
	progress.add_theme_stylebox_override(
		"fill", _panel_style(signature_color, signature_color, 0, 4, 0)
	)
	progress.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row_content.add_child(progress)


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
