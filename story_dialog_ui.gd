extends Control

signal event_finished(event_id: String)

@onready var title_label: Label = $Panel/VBox/TitleLabel
@onready var speaker_label: Label = $Panel/VBox/SpeakerLabel
@onready var dialog_label: RichTextLabel = $Panel/VBox/DialogLabel
@onready var npc_portrait: TextureRect = $NpcPortrait
@onready var choices_container: VBoxContainer = $Panel/VBox/ChoicesContainer
@onready var next_button: Button = $Panel/VBox/NextButton

@export var portrait_textures: Dictionary = {} # key: "nadia_happy", "clara_sad", dll.

var current_event: Dictionary = {}
var line_index: int = 0
var in_reply_phase: bool = false
var pending_reply: Dictionary = {}

func _ready() -> void:
	visible = false
	next_button.pressed.connect(_on_next_pressed)

func start_event(event_data: Dictionary) -> void:
	if event_data.is_empty():
		return
	current_event = event_data
	line_index = 0
	in_reply_phase = false
	pending_reply = {}
	visible = true
	title_label.text = StoryEvents.format_text(str(event_data.get("title", "")))
	_clear_choices()
	_set_portrait(str(event_data.get("npc_slot", "")), str(event_data.get("npc_expression", "normal")))
	_show_current_line()

func _show_current_line() -> void:
	var lines: Array = current_event.get("lines", [])
	if line_index < lines.size():
		var item: Dictionary = lines[line_index]
		speaker_label.text = StoryEvents.format_text(str(item.get("speaker", "")))
		dialog_label.text = StoryEvents.format_text(str(item.get("text", "")))
		next_button.visible = true
		next_button.text = "Lanjut"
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
		btn.pressed.connect(_on_choice_selected.bind(ch))
		choices_container.add_child(btn)

func _on_choice_selected(choice: Dictionary) -> void:
	_clear_choices()
	StoryEvents.apply_choice_effects(choice)
	_set_portrait(
		str(current_event.get("npc_slot", "")),
		str(choice.get("npc_expression", "normal"))
	)
	speaker_label.text = StoryEvents.format_text(str(choice.get("reply_speaker", "")))
	dialog_label.text = StoryEvents.format_text(str(choice.get("reply_text", "")))
	in_reply_phase = true
	next_button.visible = true
	next_button.text = "Selesai"

func _on_next_pressed() -> void:
	if in_reply_phase:
		var ev_id := str(current_event.get("id", ""))
		StoryEvents.mark_event_triggered(ev_id)
		visible = false
		event_finished.emit(ev_id)
		return
	line_index += 1
	_show_current_line()

func _set_portrait(slot: String, expression: String) -> void:
	var key := StoryEvents.get_npc_sprite_key(slot, expression)
	if portrait_textures.has(key):
		npc_portrait.texture = portrait_textures[key]

func _clear_choices() -> void:
	for child in choices_container.get_children():
		child.queue_free()
