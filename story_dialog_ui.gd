extends Control

signal event_finished(event_id: String)

@onready var panel: PanelContainer = $Panel
@onready var speaker_label: Label = $Panel/VBox/ContentRow/ContentColumn/Header/SpeakerLabel
@onready var dialog_label: RichTextLabel = $Panel/VBox/ContentRow/ContentColumn/DialogLabel
@onready var left_portrait: TextureRect = $LeftPortrait
@onready var right_portrait: TextureRect = $RightPortrait
@onready var choices_container: HBoxContainer = $Panel/VBox/ContentRow/ContentColumn/ChoicesContainer
@onready var next_button: Button = $Panel/VBox/ContentRow/ContentColumn/NextButton
@onready var transition_fade: ColorRect = $TransitionFade
var skip_button: Button

@export var portrait_textures: Dictionary = {} # key: "nadia_happy", "clara_sad", dll.

const PORTRAIT_TEXTURE_PATHS: Dictionary = {
	"mc_male_normal": "res://assets/characters/mc_male.png",
	"mc_male_focused": "res://assets/characters/mc_male_focused.png",
	"mc_male_happy": "res://assets/characters/mc_male_happy.png",
	"mc_male_stressed": "res://assets/characters/mc_male_stressed.png",
	"mc_male_tired": "res://assets/characters/mc_male_tired.png",
	"mc_female_normal": "res://assets/characters/mc_female.png",
	"mc_female_focused": "res://assets/characters/mc_female_focused.png",
	"mc_female_happy": "res://assets/characters/mc_female_happy.png",
	"mc_female_stressed": "res://assets/characters/mc_female_stressed.png",
	"mc_female_tired": "res://assets/characters/mc_female_tired.png",
	"clara_normal": "res://assets/characters/npc1_clara fix.png",
	"clara_fix": "res://assets/characters/npc1_clara fix.png",
	"clara_happy": "res://assets/characters/npc1_clara_happy.png",
	"clara_sad": "res://assets/characters/npc1_clara_saddisappointed.png",
	"clara_saddisappointed": "res://assets/characters/npc1_clara_saddisappointed.png",
	"clara_stressed": "res://assets/characters/npc1_clara_serious.png",
	"clara_serious": "res://assets/characters/npc1_clara_serious.png",
	"clara_senous": "res://assets/characters/npc1_clara_serious.png",
	"clara_shocked": "res://assets/characters/npc1_clara_shockedguilty.png",
	"clara_shockedguilty": "res://assets/characters/npc1_clara_shockedguilty.png",
	"calvin_normal": "res://assets/characters/npc1_calvin fix.png",
	"calvin_fix": "res://assets/characters/npc1_calvin fix.png",
	"calvin_happy": "res://assets/characters/npc1_calvin_happy.png",
	"calvin_sad": "res://assets/characters/npc1_calvin_disapointed.png",
	"calvin_saddisappointed": "res://assets/characters/npc1_calvin_disapointed.png",
	"calvin_disapointed": "res://assets/characters/npc1_calvin_disapointed.png",
	"calvin_stressed": "res://assets/characters/npc1_calvin_serious.png",
	"calvin_serious": "res://assets/characters/npc1_calvin_serious.png",
	"calvin_senous": "res://assets/characters/npc1_calvin_serious.png",
	"calvin_shocked": "res://assets/characters/npc1_calvin_shockedguilty.png",
	"calvin_shockedguilty": "res://assets/characters/npc1_calvin_shockedguilty.png",
	"nadia_normal": "res://assets/characters/npc2_nadia.png",
	"nadia_happy": "res://assets/characters/npc2_nadia_happy.png",
	"nadia_sad": "res://assets/characters/npc2_nadia_saddisappointed.png",
	"nadia_saddisappointed": "res://assets/characters/npc2_nadia_saddisappointed.png",
	"nadia_stressed": "res://assets/characters/npc2_nadia_serious.png",
	"nadia_serious": "res://assets/characters/npc2_nadia_serious.png",
	"nadia_senous": "res://assets/characters/npc2_nadia_serious.png",
	"nadia_shocked": "res://assets/characters/npc2_nadia_shockedguilty.png",
	"nadia_shockedguilty": "res://assets/characters/npc2_nadia_shockedguilty.png",
	"nathan_normal": "res://assets/characters/npc2_nathan.png",
	"nathan_happy": "res://assets/characters/npc2_nathan_happy.png",
	"nathan_sad": "res://assets/characters/npc2_nathan_saddisappointed.png",
	"nathan_saddisappointed": "res://assets/characters/npc2_nathan_saddisappointed.png",
	"nathan_stressed": "res://assets/characters/npc2_nathan_serious.png",
	"nathan_serious": "res://assets/characters/npc2_nathan_serious.png",
	"nathan_senous": "res://assets/characters/npc2_nathan_serious.png",
	"nathan_shocked": "res://assets/characters/npc2_nathan_shockedguilty.png",
	"nathan_shockedguilty": "res://assets/characters/npc2_nathan_shockedguilty.png",
	"raka_normal": "res://assets/characters/npc3_raka_pegangHP.png",
	"raka_pegangHP": "res://assets/characters/npc3_raka_pegangHP.png",
	"raka_happy": "res://assets/characters/npc3_raka_happy.png",
	"raka_stressed": "res://assets/characters/npc3_raka_panicked.png",
	"raka_panicked": "res://assets/characters/npc3_raka_panicked.png",
	"raka_panicked_needfixgelanginconsistent": "res://assets/characters/npc3_raka_panicked.png",
	"raka_smug": "res://assets/characters/npc3_raka_smugexcited.png",
	"raka_smugexcited": "res://assets/characters/npc3_raka_smugexcited.png",
	"rara_normal": "res://assets/characters/npc3_rara_pegangHP.png",
	"rara_pegangHP": "res://assets/characters/npc3_rara_pegangHP.png",
	"rara_happy": "res://assets/characters/npc3_rara_happy.png",
	"rara_stressed": "res://assets/characters/npc3_rara_panicked_needfixgelanginconsistent.png",
	"rara_panicked": "res://assets/characters/npc3_rara_panicked_needfixgelanginconsistent.png",
	"rara_panicked_needfixgelanginconsistent": "res://assets/characters/npc3_rara_panicked_needfixgelanginconsistent.png",
	"rara_smug": "res://assets/characters/npc3_rara_smugexcited.png",
	"rara_smugexcited": "res://assets/characters/npc3_rara_smugexcited.png",
	"ibu_normal": "res://assets/characters/npc4_ibu.png",
	"ibu_forced_smile": "res://assets/characters/npc4_ibu.png",
	"ibu_touched": "res://assets/characters/npc4_ibu_touchedhappy.png",
	"ibu_touchedhappy": "res://assets/characters/npc4_ibu_touchedhappy.png",
	"ibu_sad": "res://assets/characters/npc4_ibu_worried.png",
	"ibu_stressed": "res://assets/characters/npc4_ibu_worried.png",
	"ibu_worried": "res://assets/characters/npc4_ibu_worried.png",
	"pak_budi_normal": "res://assets/characters/npc5_pakbudi.png",
	"pak_budi_happy": "res://assets/characters/npc5_pakbudi_happy.png",
	"pak_budi_stressed": "res://assets/characters/npc5_pakbudi_serious.png",
	"pak_budi_serious": "res://assets/characters/npc5_pakbudi_serious.png",
}

const PORTRAIT_BASE_PATHS: Dictionary = {
	"mc_male": "res://assets/characters/mc_male.png",
	"mc_female": "res://assets/characters/mc_female.png",
	"clara": "res://assets/characters/npc1_clara fix.png",
	"calvin": "res://assets/characters/npc1_calvin fix.png",
	"nadia": "res://assets/characters/npc2_nadia.png",
	"nathan": "res://assets/characters/npc2_nathan.png",
	"raka": "res://assets/characters/npc3_raka_pegangHP.png",
	"rara": "res://assets/characters/npc3_rara_pegangHP.png",
	"ibu": "res://assets/characters/npc4_ibu.png",
	"pak_budi": "res://assets/characters/npc5_pakbudi.png",
}

const EVENT_FADE_SECONDS := 0.25
const EVENT_BLACK_HOLD_SECONDS := 0.3
const DEFAULT_TYPEWRITER_SECONDS_PER_CHARACTER := 0.025

var current_event: Dictionary = {}
var line_index: int = 0
var in_reply_phase: bool = false
var pending_reply: Dictionary = {}
var _logged_missing_portrait_keys: Dictionary = {}
var _typewriter_tween: Tween
var _is_typing: bool = false
var _event_transition_active: bool = false
var _reply_stage: String = ""
var _left_portrait_bob_tween: Tween
var _right_portrait_bob_tween: Tween
var _left_portrait_base_offsets := Vector4.ZERO
var _right_portrait_base_offsets := Vector4.ZERO

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	visible = false
	_clear_portraits()
	visibility_changed.connect(_on_visibility_changed)
	next_button.pressed.connect(_on_next_pressed)
	_style_dialog_button(next_button)
	skip_button = Button.new()
	skip_button.text = "Skip"
	skip_button.tooltip_text = "Lewati prolog"
	skip_button.anchor_left = 0.91
	skip_button.anchor_top = 0.66
	skip_button.anchor_right = 0.975
	skip_button.anchor_bottom = 0.70
	skip_button.custom_minimum_size = Vector2(68, 24)
	skip_button.add_theme_font_size_override("font_size", 11)
	skip_button.z_index = 10
	skip_button.mouse_filter = Control.MOUSE_FILTER_STOP
	skip_button.visible = false
	skip_button.pressed.connect(_on_skip_pressed)
	_style_dialog_button(skip_button)
	add_child(skip_button)

func _on_visibility_changed() -> void:
	if not is_visible_in_tree():
		_stop_portrait_bobs()

func start_event(event_data: Dictionary) -> void:
	if event_data.is_empty() or _event_transition_active:
		return
	current_event = event_data.duplicate(true)
	line_index = 0
	in_reply_phase = false
	pending_reply = {}
	_reply_stage = ""
	_stop_typewriter()
	visible = true
	panel.visible = false
	speaker_label.text = ""
	dialog_label.text = ""
	_clear_choices()
	_clear_portraits()
	skip_button.visible = false
	transition_fade.color = Color(0.0, 0.0, 0.0, 0.0)
	transition_fade.visible = true
	_event_transition_active = true

	var fade_in := create_tween()
	fade_in.tween_property(transition_fade, "color:a", 1.0, EVENT_FADE_SECONDS)
	await fade_in.finished
	await get_tree().create_timer(EVENT_BLACK_HOLD_SECONDS).timeout

	panel.visible = true
	_show_current_line()
	var fade_out := create_tween()
	fade_out.tween_property(transition_fade, "color:a", 0.0, EVENT_FADE_SECONDS)
	await fade_out.finished
	transition_fade.visible = false
	_event_transition_active = false
	skip_button.visible = _is_skip_allowed()

func _show_current_line() -> void:
	var lines: Array = current_event.get("lines", [])
	if line_index < lines.size():
		var item: Dictionary = lines[line_index]
		var speaker := str(item.get("speaker", ""))
		speaker_label.text = StoryEvents.format_text(speaker)
		_show_dialog_text(str(item.get("text", "")))
		_update_portraits(
			speaker,
			str(item.get("npc_expression", current_event.get("npc_expression", "normal"))),
			str(item.get("mc_expression", current_event.get("mc_expression", "")))
		)
		next_button.visible = true
		next_button.text = (
			"Selesai"
			if current_event.get("choices", []).is_empty()
			and line_index >= lines.size() - 1
			else "Lanjut"
		)
	else:
		next_button.visible = false
		_populate_choices()

func _populate_choices() -> void:
	_clear_choices()
	var choices: Array = current_event.get("choices", [])
	for i in range(choices.size()):
		var ch: Dictionary = choices[i]
		var btn := Button.new()
		btn.text = StoryEvents.format_text(str(ch.get("text", "")))
		btn.custom_minimum_size = Vector2(0, 42)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_style_dialog_button(btn)
		btn.pressed.connect(_on_choice_selected.bind(ch))
		choices_container.add_child(btn)
	if choices.is_empty():
		next_button.visible = true
		next_button.text = "Selesai"

func _on_choice_selected(choice: Dictionary) -> void:
	_clear_choices()
	StoryEvents.apply_choice_effects(choice)
	pending_reply = choice.duplicate(true)
	in_reply_phase = true
	_reply_stage = "mc"
	var mc_speaker := GameData.player_name.strip_edges()
	if mc_speaker.is_empty():
		mc_speaker = "Kamu"
	speaker_label.text = StoryEvents.format_text(mc_speaker)
	_show_dialog_text(str(choice.get("mc_reply_text", choice.get("text", ""))))
	_update_portraits(
		mc_speaker,
		str(choice.get("npc_expression", current_event.get("npc_expression", "normal"))),
		str(choice.get("mc_expression", current_event.get("mc_expression", "")))
	)
	next_button.visible = true
	next_button.text = "Lanjut"

func _on_next_pressed() -> void:
	if _is_typing:
		_finish_typewriter()
		return
	if in_reply_phase:
		if _reply_stage == "mc":
			_show_npc_reply()
		else:
			_finish_event()
		return
	var lines: Array = current_event.get("lines", [])
	var choices: Array = current_event.get("choices", [])
	if choices.is_empty() and line_index >= lines.size() - 1:
		_finish_event()
		return
	line_index += 1
	_show_current_line()

func _on_skip_pressed() -> void:
	if (
		_event_transition_active
		or not is_instance_valid(skip_button)
		or not skip_button.visible
		or not _is_skip_allowed()
	):
		return
	_finish_event()


func _is_skip_allowed() -> bool:
	return (
		str(current_event.get("id", "")) == "day_1_prologue"
		and bool(current_event.get("allow_skip", false))
	)


func _show_npc_reply() -> void:
	var reply_text := str(pending_reply.get("reply_text", ""))
	if reply_text.is_empty():
		_finish_event()
		return

	_reply_stage = "npc"
	var reply_speaker := str(pending_reply.get("reply_speaker", ""))
	speaker_label.text = StoryEvents.format_text(reply_speaker)
	_show_dialog_text(reply_text)
	_update_portraits(
		reply_speaker,
		str(pending_reply.get("npc_expression", current_event.get("npc_expression", "normal"))),
		str(pending_reply.get("mc_expression", current_event.get("mc_expression", "")))
	)
	next_button.visible = true
	next_button.text = "Selesai"


func _finish_event() -> void:
	var ev_id := str(current_event.get("id", ""))
	StoryEvents.mark_event_triggered(ev_id)
	visible = false
	skip_button.visible = false
	_stop_typewriter()
	_clear_choices()
	_clear_portraits()
	current_event.clear()
	pending_reply.clear()
	line_index = 0
	in_reply_phase = false
	_reply_stage = ""
	event_finished.emit(ev_id)


func _show_dialog_text(raw_text: String) -> void:
	_stop_typewriter()
	dialog_label.text = StoryEvents.format_text(raw_text)
	dialog_label.visible_characters = 0
	var character_count := dialog_label.get_total_character_count()
	if character_count <= 0:
		dialog_label.visible_characters = -1
		return

	_is_typing = true
	_typewriter_tween = create_tween()
	_typewriter_tween.tween_property(
		dialog_label,
		"visible_characters",
		character_count,
		float(character_count) * _get_typewriter_interval()
	)
	_typewriter_tween.finished.connect(_on_typewriter_finished)


func _finish_typewriter() -> void:
	if _typewriter_tween != null and _typewriter_tween.is_running():
		_typewriter_tween.kill()
	_typewriter_tween = null
	dialog_label.visible_characters = dialog_label.get_total_character_count()
	_is_typing = false


func _stop_typewriter() -> void:
	if _typewriter_tween != null and _typewriter_tween.is_running():
		_typewriter_tween.kill()
	_typewriter_tween = null
	_is_typing = false


func _on_typewriter_finished() -> void:
	_typewriter_tween = null
	_is_typing = false


func _get_typewriter_interval() -> float:
	if "text_speed" in GameData:
		match clampi(int(GameData.get("text_speed")), 1, 3):
			1:
				return 0.045
			2:
				return DEFAULT_TYPEWRITER_SECONDS_PER_CHARACTER
			3:
				return 0.012
	return DEFAULT_TYPEWRITER_SECONDS_PER_CHARACTER


func _update_portraits(speaker: String, npc_expression: String, mc_expression: String) -> void:
	_clear_portraits()
	if _is_narrator(speaker):
		return

	var npc_slot := str(current_event.get("npc_slot", ""))
	var mc_texture := _get_mc_portrait(mc_expression)
	var npc_texture := _get_npc_portrait(npc_slot, npc_expression)
	var mc_is_speaking := _is_mc_speaker(speaker)
	var npc_is_speaking := _is_npc_speaker(speaker, npc_slot)

	if mc_texture != null and npc_texture != null:
		_set_portrait(left_portrait, mc_texture, "left", 1.0 if mc_is_speaking else 0.45)
		_set_portrait(right_portrait, npc_texture, "right", 1.0 if npc_is_speaking else 0.45)
	elif mc_texture != null and mc_is_speaking:
		_set_portrait(
			left_portrait,
			mc_texture,
			"center",
			1.0
		)
	elif npc_texture != null and npc_is_speaking:
		_set_portrait(
			right_portrait,
			npc_texture,
			"center",
			1.0
		)


func _get_mc_portrait(expression: String) -> Texture2D:
	var resolved_expression := expression if not expression.is_empty() else "normal"
	var gender := "female" if GameData.player_gender == "female" else "male"
	var slot_key := "mc_%s" % gender
	return _load_portrait_texture(
		"%s_%s" % [slot_key, resolved_expression],
		slot_key
	)


func _get_npc_portrait(slot: String, expression: String) -> Texture2D:
	if slot.is_empty():
		return null
	var key := StoryEvents.get_npc_sprite_key(slot, expression)
	var slot_key := StoryEvents.get_npc_sprite_key(slot, "normal").trim_suffix("_normal")
	return _load_portrait_texture(key, slot_key)


func _load_portrait_texture(sprite_key: String, slot_key: String) -> Texture2D:
	if portrait_textures.has(sprite_key):
		var override_texture := portrait_textures[sprite_key] as Texture2D
		if override_texture != null:
			return override_texture

	var normal_key := "%s_normal" % slot_key
	var candidate_paths: Array[String] = [
		str(PORTRAIT_TEXTURE_PATHS.get(sprite_key, "")),
		str(PORTRAIT_TEXTURE_PATHS.get(normal_key, "")),
		str(PORTRAIT_BASE_PATHS.get(slot_key, "")),
	]
	for texture_path in candidate_paths:
		if texture_path.is_empty() or not ResourceLoader.exists(texture_path):
			continue
		var texture := load(texture_path) as Texture2D
		if texture != null:
			return texture

	if not _logged_missing_portrait_keys.has(sprite_key):
		push_warning("No portrait texture found for key '%s'." % sprite_key)
		_logged_missing_portrait_keys[sprite_key] = true
	return null


func _set_portrait(portrait: TextureRect, texture: Texture2D, side: String, alpha: float) -> void:
	match side:
		"left":
			_set_portrait_anchors(portrait, 0.04, 0.35)
		"right":
			_set_portrait_anchors(portrait, 0.65, 0.96)
		_:
			_set_portrait_anchors(portrait, 0.34, 0.66)
	portrait.texture = texture
	portrait.modulate = Color(1.0, 1.0, 1.0, alpha)
	portrait.visible = true
	_start_portrait_bob(portrait, is_equal_approx(alpha, 1.0))


func _set_portrait_anchors(portrait: TextureRect, left: float, right: float) -> void:
	portrait.anchor_left = left
	portrait.anchor_top = 0.2
	portrait.anchor_right = right
	portrait.anchor_bottom = 0.74
	portrait.offset_left = 0.0
	portrait.offset_top = 0.0
	portrait.offset_right = 0.0
	portrait.offset_bottom = 0.0


func _clear_portraits() -> void:
	_stop_portrait_bobs()
	for portrait in [left_portrait, right_portrait]:
		if not is_instance_valid(portrait):
			continue
		portrait.texture = null
		portrait.modulate = Color.WHITE
		portrait.visible = false
		_set_portrait_anchors(portrait, 0.04, 0.35)


func _start_portrait_bob(portrait: TextureRect, is_speaking: bool) -> void:
	if not is_instance_valid(portrait):
		return

	var is_left := portrait == left_portrait
	var base_offsets := Vector4(
		portrait.offset_left,
		portrait.offset_top,
		portrait.offset_right,
		portrait.offset_bottom
	)
	var previous_tween := _left_portrait_bob_tween if is_left else _right_portrait_bob_tween
	if previous_tween != null and previous_tween.is_running():
		previous_tween.kill()

	var amplitude := 4.0 if is_speaking else 2.5
	var period := 1.8 if is_speaking else 2.1
	var bob_tween := create_tween().set_loops()
	bob_tween.tween_method(
		Callable(self, "_apply_portrait_bob").bind(
			weakref(portrait),
			base_offsets,
			amplitude
		),
		0.0,
		TAU,
		period
	)
	if is_left:
		_left_portrait_base_offsets = base_offsets
		_left_portrait_bob_tween = bob_tween
	else:
		_right_portrait_base_offsets = base_offsets
		_right_portrait_bob_tween = bob_tween


func _apply_portrait_bob(
	phase: float,
	portrait_ref: WeakRef,
	base_offsets: Vector4,
	amplitude: float
) -> void:
	var node: Variant = portrait_ref.get_ref()
	if not is_instance_valid(node):
		return
	var portrait := node as TextureRect
	if portrait == null:
		return

	var bob_offset := -((sin(phase) + 1.0) * 0.5 * amplitude)
	portrait.offset_left = base_offsets.x
	portrait.offset_top = base_offsets.y + bob_offset
	portrait.offset_right = base_offsets.z
	portrait.offset_bottom = base_offsets.w + bob_offset


func _stop_portrait_bobs() -> void:
	if _left_portrait_bob_tween != null and _left_portrait_bob_tween.is_running():
		_left_portrait_bob_tween.kill()
	_left_portrait_bob_tween = null
	if _right_portrait_bob_tween != null and _right_portrait_bob_tween.is_running():
		_right_portrait_bob_tween.kill()
	_right_portrait_bob_tween = null

	if is_instance_valid(left_portrait):
		_restore_portrait_offsets(left_portrait, _left_portrait_base_offsets)
	if is_instance_valid(right_portrait):
		_restore_portrait_offsets(right_portrait, _right_portrait_base_offsets)
	_left_portrait_base_offsets = Vector4.ZERO
	_right_portrait_base_offsets = Vector4.ZERO


func _restore_portrait_offsets(portrait: TextureRect, offsets: Vector4) -> void:
	if not is_instance_valid(portrait):
		return
	portrait.offset_left = offsets.x
	portrait.offset_top = offsets.y
	portrait.offset_right = offsets.z
	portrait.offset_bottom = offsets.w


func _is_narrator(speaker: String) -> bool:
	var normalized := StoryEvents.format_text(speaker).strip_edges().to_lower()
	return normalized in ["narator", "narrator", "narasi"]


func _is_mc_speaker(speaker: String) -> bool:
	var normalized := StoryEvents.format_text(speaker).strip_edges().to_lower()
	var player_name := str(GameData.player_name).strip_edges().to_lower()
	return normalized in ["kamu", "mc", "pemain"] or (
		not player_name.is_empty() and normalized == player_name
	)


func _is_npc_speaker(speaker: String, slot: String) -> bool:
	if slot.is_empty():
		return false
	return (
		StoryEvents.format_text(speaker).strip_edges().to_lower()
		== StoryEvents.get_npc_name(slot).strip_edges().to_lower()
	)


func _style_dialog_button(button: Button) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#FFF9EC")
	normal.border_color = Color("#D97736")
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(7)
	normal.content_margin_left = 8
	normal.content_margin_right = 8
	normal.content_margin_top = 4
	normal.content_margin_bottom = 4
	button.add_theme_stylebox_override("normal", normal)

	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#F5E3C8")
	button.add_theme_stylebox_override("hover", hover)

	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#E8C49B")
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", Color("#5A321E"))
	button.add_theme_color_override("font_hover_color", Color("#5A321E"))
	button.add_theme_color_override("font_pressed_color", Color("#5A321E"))

func _clear_choices() -> void:
	for child in choices_container.get_children():
		child.queue_free()
