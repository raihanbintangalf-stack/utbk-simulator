extends Node

var player_name: String = ""
var avatar_gender: String = "Cowok"
var origin_id: String = "ambis"
var origin_title: String = ""
var selected_majors: Array[Dictionary] = []

var current_day: int = 1
var max_days: int = 100
var stamina: int = 100
var max_stamina: int = 100
var fokus: int = 70
var stress: int = 10
var uang_saku: int = 50000
var skor_tryout: int = 450


func reset_new_game() -> void:
	_reset_core_stats()
	selected_majors.clear()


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
