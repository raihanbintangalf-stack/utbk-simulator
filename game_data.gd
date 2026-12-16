extends Node

const SUBTEST_INFO: Dictionary = {
	"PU": {"name": "Penalaran Umum", "color": "#2563EB"},
	"PK": {"name": "Pengetahuan Kuantitatif", "color": "#7C3AED"},
	"PM": {"name": "Penalaran Matematika", "color": "#0891B2"},
	"PPU": {"name": "Pengetahuan & Pemahaman Umum", "color": "#EA580C"},
	"PBM": {"name": "Pemahaman Bacaan & Menulis", "color": "#DB2777"},
	"LBI": {"name": "Literasi Bahasa Indonesia", "color": "#DC2626"},
	"LBE": {"name": "Literasi Bahasa Inggris", "color": "#047857"},
}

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
var skor_to: int:
	get:
		return skor_tryout
	set(value):
		skor_tryout = value
var subtest_scores: Dictionary = {}
var subtest_spread: Dictionary = {}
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


func train_subtest(subtest_code: String, base_gain: int) -> Dictionary:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return {}
	if not subtest_scores.has(subtest_code) or not subtest_spread.has(subtest_code):
		push_error("UTBK subtest state is not initialized: %s" % subtest_code)
		return {}

	subtest_scores[subtest_code] = clampi(
		int(subtest_scores[subtest_code]) + base_gain, 200, 1000
	)
	subtest_spread[subtest_code] = maxi(4, int(subtest_spread[subtest_code]) - 2)
	skor_to = _get_subtest_average_score()
	var prediction := get_subtest_range(subtest_code)
	return {
		"min": prediction.x,
		"max": prediction.y,
		"gain": base_gain,
	}


func get_subtest_range(subtest_code: String) -> Vector2i:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return Vector2i.ZERO
	if not subtest_scores.has(subtest_code) or not subtest_spread.has(subtest_code):
		push_error("UTBK subtest state is not initialized: %s" % subtest_code)
		return Vector2i.ZERO

	var score := int(subtest_scores[subtest_code])
	var spread := int(subtest_spread[subtest_code])
	return Vector2i(
		clampi(score - spread, 200, 1000),
		clampi(score + spread, 200, 1000)
	)


func get_overall_prediction_range() -> Vector2i:
	if subtest_scores.is_empty() or subtest_spread.is_empty():
		push_error("UTBK subtest state is not initialized.")
		return Vector2i.ZERO

	var minimum_total := 0
	var maximum_total := 0
	for subtest_code in SUBTEST_INFO:
		var prediction := get_subtest_range(str(subtest_code))
		minimum_total += prediction.x
		maximum_total += prediction.y
	return Vector2i(
		roundi(float(minimum_total) / SUBTEST_INFO.size()),
		roundi(float(maximum_total) / SUBTEST_INFO.size())
	)


func _reset_subtest_state() -> void:
	subtest_scores.clear()
	subtest_spread.clear()
	for subtest_code in SUBTEST_INFO:
		subtest_scores[subtest_code] = 325 + randi_range(-10, 10)
		subtest_spread[subtest_code] = 24
	skor_to = _get_subtest_average_score()


func _get_subtest_average_score() -> int:
	var total := 0
	for subtest_code in SUBTEST_INFO:
		total += int(subtest_scores.get(subtest_code, 0))
	return roundi(float(total) / SUBTEST_INFO.size())


func _sync_subtests_to_overall_score() -> void:
	var score_offset := skor_tryout - _get_subtest_average_score()
	for subtest_code in SUBTEST_INFO:
		subtest_scores[subtest_code] = clampi(
			int(subtest_scores[subtest_code]) + score_offset, 200, 1000
		)
	skor_tryout = _get_subtest_average_score()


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
	_sync_subtests_to_overall_score()


func _reset_core_stats() -> void:
	current_day = 1
	max_days = 100
	stamina = 100
	max_stamina = 100
	fokus = 70
	stress = 10
	uang_saku = 50000
	skor_tryout = 450
	_reset_subtest_state()
	skill_levels = {"book": 0, "muscle": 0, "coin": 0}
	skill_exp = {"book": 0, "muscle": 0, "coin": 0}
