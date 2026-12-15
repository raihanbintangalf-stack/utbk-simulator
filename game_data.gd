extends Node

var player_name: String = ""
var avatar_gender: String = "Cowok"
var origin_id: String = "ambis"
var origin_title: String = ""
var selected_majors: Array[Dictionary] = []

var current_day: int = 1
var current_session: int = 0
var current_time_str: String = "07:00 WIB"
var max_days: int = 100
var stamina: int = 100
var max_stamina: int = 100
var fokus: int = 70
var stress: int = 10
var uang_saku: int = 50000
var skor_tryout: int = 450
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
	current_session = 0
	current_time_str = "07:00 WIB"
	reset_daily_delta()
	selected_majors.clear()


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
