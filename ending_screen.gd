extends Control

@onready var category_label: Label = $Panel/VBox/CategoryLabel
@onready var title_label: Label = $Panel/VBox/TitleLabel
@onready var subtitle_label: Label = $Panel/VBox/SubtitleLabel
@onready var summary_label: RichTextLabel = $Panel/VBox/SummaryLabel
@onready var gallery_count_label: Label = $Panel/VBox/GalleryCountLabel

const UNLOCK_SAVE_PATH := "user://unlocked_endings.save"

func _ready() -> void:
	var ctx := _build_context_from_game_data()
	var ending := EndingEvaluator.evaluate(ctx)
	_save_unlocked_ending(ending["id"])
	_render_ending(ending, ctx)

func _build_context_from_game_data() -> Dictionary:
	var passing_grades := {1: 650, 2: 610, 4: 550}
	for major in GameData.selected_majors:
		var rank := int(major.get("rank", 0))
		if passing_grades.has(rank):
			passing_grades[rank] = int(major.get("passing_grade", passing_grades[rank]))

	return {
		"skor_akhir": GameData.skor_tryout,
		"pg_pilihan_1": passing_grades[1],
		"pg_pilihan_2": passing_grades[2],
		"pg_pilihan_4": passing_grades[4],
		"stress": GameData.stress,
		"stamina": GameData.stamina,
		"uang": GameData.uang_saku,
		"gym_max_tier": (
			GameData.gym_membership_tier == "premium"
			and GameData.gym_membership_days_left > 0
		),
		"npc_affinity": StoryEvents.npc_affinity,
		"story_flags": StoryEvents.story_flags
	}

func _save_unlocked_ending(ending_id: String) -> void:
	var unlocked := _load_unlocked_endings()
	if not unlocked.has(ending_id):
		unlocked[ending_id] = true
		var file := FileAccess.open(UNLOCK_SAVE_PATH, FileAccess.WRITE)
		if file != null:
			file.store_var(unlocked)

func _load_unlocked_endings() -> Dictionary:
	if not FileAccess.file_exists(UNLOCK_SAVE_PATH):
		return {}
	var file := FileAccess.open(UNLOCK_SAVE_PATH, FileAccess.READ)
	if file == null:
		return {}
	var data = file.get_var()
	return data if data is Dictionary else {}

func _render_ending(ending: Dictionary, ctx: Dictionary) -> void:
	category_label.text = ending["category"]
	title_label.text = ending["title"]
	subtitle_label.text = ending["subtitle"]
	summary_label.text = "Skor Akhir: %d | Uang: Rp %d | Stres: %d" % [
		int(ctx["skor_akhir"]),
		int(ctx["uang"]),
		int(ctx["stress"])
	]
	var unlocked := _load_unlocked_endings()
	gallery_count_label.text = "Ending Terbuka: %d / %d" % [unlocked.size(), EndingEvaluator.ENDINGS.size()]
