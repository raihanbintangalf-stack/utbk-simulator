extends Node

var player_name: String = ""
var avatar_gender: String = "Cowok"
var origin_id: String = "ambis"
var origin_title: String = ""
var selected_majors: Array[Dictionary] = []

var current_day: int = 1
var current_hour: int = 7
var current_session: int:
	get:
		return get_session_index()
	set(value):
		match value:
			0:
				current_hour = 7
			1:
				current_hour = 13
			_:
				current_hour = 20
var current_time_str: String:
	get:
		return get_time_string()
	set(value):
		current_hour = value.get_slice(":", 0).to_int()
var max_days: int = 100
var stamina: int = 100
var max_stamina: int = 100
var fokus: int = 70
var stress: int = 10
var uang_saku: int = 50000
var skor_tryout: int = 450
var skill_levels: Dictionary = {"book": 0, "muscle": 0, "coin": 0}
var skill_exp: Dictionary = {"book": 0, "muscle": 0, "coin": 0}
var daily_delta: Dictionary = {
	"skor": 0,
	"stamina": 0,
	"max_stamina": 0,
	"fokus": 0,
	"stress": 0,
	"uang": 0,
	"events": []
}


func reset_new_game() -> void:
	_reset_core_stats()
	current_hour = 7
	reset_daily_delta()
	selected_majors.clear()


func get_time_string() -> String:
	return "%02d:00 WIB" % current_hour


func get_session_index() -> int:
	if current_hour < 13:
		return 0
	if current_hour < 20:
		return 1
	return 2


func get_skill_level(category: String) -> int:
	if not skill_levels.has(category):
		push_error("Unknown skill category: %s" % category)
		return 0
	return int(skill_levels[category])


func get_skill_exp(category: String) -> int:
	if not skill_exp.has(category):
		push_error("Unknown skill category: %s" % category)
		return 0
	return int(skill_exp[category])


func get_skill_exp_required(category: String) -> int:
	var level := get_skill_level(category)
	if level >= 10:
		return 0
	return get_skill_exp_needed(level)


func get_skill_exp_needed(level: int) -> int:
	return roundi(45.0 * pow(1.38, level))


func add_skill_exp(category: String, amount: int) -> bool:
	if not skill_levels.has(category) or not skill_exp.has(category):
		push_error("Unknown skill category: %s" % category)
		return false
	if amount <= 0:
		push_error("Skill EXP amount must be positive.")
		return false

	var level := int(skill_levels[category])
	if level >= 10:
		return false
	skill_exp[category] = int(skill_exp[category]) + amount
	var leveled_up := false
	while level < 10:
		var required := get_skill_exp_needed(level)
		if int(skill_exp[category]) < required:
			break
		skill_exp[category] = int(skill_exp[category]) - required
		level += 1
		leveled_up = true
	skill_levels[category] = level
	if level >= 10:
		skill_exp[category] = 0
	return leveled_up


func get_stamina_cost_multiplier() -> float:
	var muscle_level := clampi(get_skill_level("muscle"), 0, 10)
	return lerpf(1.5, 0.2, float(muscle_level) / 10.0)


func reset_daily_delta() -> void:
	daily_delta = {
		"skor": 0,
		"stamina": 0,
		"max_stamina": 0,
		"fokus": 0,
		"stress": 0,
		"uang": 0,
		"events": []
	}


func record_daily_change(
	skor_d: int,
	stam_d: int,
	max_stam_d: int,
	fok_d: int,
	str_d: int,
	uang_d: int,
	log_msg: String
) -> void:
	var previous_stamina := stamina
	var previous_max_stamina := max_stamina
	var previous_fokus := fokus
	var previous_stress := stress

	skor_tryout += skor_d
	max_stamina = maxi(1, max_stamina + max_stam_d)
	stamina = clampi(stamina + stam_d, 0, max_stamina)
	fokus = clampi(fokus + fok_d, 0, 100)
	stress = clampi(stress + str_d, 0, 100)
	uang_saku += uang_d

	daily_delta["skor"] += skor_d
	daily_delta["stamina"] += stamina - previous_stamina
	daily_delta["max_stamina"] += max_stamina - previous_max_stamina
	daily_delta["fokus"] += fokus - previous_fokus
	daily_delta["stress"] += stress - previous_stress
	daily_delta["uang"] += uang_d
	if not log_msg.is_empty():
		daily_delta["events"].append(log_msg)


func apply_origin_bonus(origin: String) -> void:
	_reset_core_stats()
	origin_id = origin

	match origin:
		"ambis":
			skor_tryout = 500
			stress = 25
		"gap_year":
			skor_tryout = 530
			stamina = 85
			max_stamina = 85
			uang_saku = 35000
		"warnet":
			stamina = 110
			fokus = 80
			skor_tryout = 420


func _reset_core_stats() -> void:
	current_day = 1
	max_days = 100
	stamina = 100
	max_stamina = 100
	fokus = 70
	stress = 10
	uang_saku = 50000
	skor_tryout = 450
	skill_levels = {"book": 0, "muscle": 0, "coin": 0}
	skill_exp = {"book": 0, "muscle": 0, "coin": 0}
