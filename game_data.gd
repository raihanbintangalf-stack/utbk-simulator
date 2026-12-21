extends Node

const MAX_STAMINA: int = 100
const EXERCISE_STAMINA_MULTIPLIER_LEVEL_0: float = 1.0
const EXERCISE_STAMINA_MULTIPLIER_FLOOR: float = 0.65
const MIN_SUBTEST_SCORE: int = 200
const MAX_SUBTEST_SCORE: int = 1000

const SNBT_DATA_PATHS: Array[String] = [
	"res://data/utbk_simulator_data.json",
	"res://utbk_simulator_data.json",
]

const SUBTEST_INFO: Dictionary = {
	"PU": {"name": "Penalaran Umum", "color": "#2563EB"},
	"PK": {"name": "Pengetahuan Kuantitatif", "color": "#7C3AED"},
	"PM": {"name": "Penalaran Matematika", "color": "#0891B2"},
	"PPU": {"name": "Pengetahuan & Pemahaman Umum", "color": "#EA580C"},
	"PBM": {"name": "Pemahaman Bacaan & Menulis", "color": "#DB2777"},
	"LBI": {"name": "Literasi Bahasa Indonesia", "color": "#DC2626"},
	"LBE": {"name": "Literasi Bahasa Inggris", "color": "#047857"},
}

const SUBTEST_TOPICS: Dictionary = {
	"PU": [
		"Silogisme Dasar",
		"Logika Deduktif",
		"Logika Induktif",
		"Analogi Verbal",
		"Pola Bilangan",
		"Penalaran Analitis",
		"Penarikan Kesimpulan",
		"Evaluasi Argumen",
		"Logika Kompleks",
		"Penalaran Abstrak",
		"Inferensi Kompleks",
	],
	"PPU": [
		"Makna Kata",
		"Sinonim Antonim",
		"Makna Kontekstual",
		"Hubungan Kalimat",
		"Informasi Tersurat",
		"Gagasan Utama",
		"Informasi Tersirat",
		"Tujuan Penulis",
		"Perbandingan Teks",
		"Analisis Wacana",
		"Interpretasi Kompleks",
	],
	"PBM": [
		"Struktur Kalimat",
		"Kalimat Efektif",
		"Ejaan Bahasa",
		"Kata Baku",
		"Tanda Baca",
		"Konjungsi Kalimat",
		"Struktur Paragraf",
		"Kepaduan Paragraf",
		"Perbaikan Kalimat",
		"Analisis Wacana",
		"Penyuntingan Kompleks",
	],
	"PK": [
		"Operasi Hitung",
		"Pecahan Desimal",
		"Perbandingan Rasio",
		"Aljabar Dasar",
		"Persamaan Linear",
		"Pertidaksamaan Linear",
		"Barisan Deret",
		"Statistika Dasar",
		"Peluang Kombinatorika",
		"Geometri Lanjut",
		"Optimasi Matematis",
	],
	"LBI": [
		"Pemahaman Teks",
		"Informasi Penting",
		"Ide Pokok",
		"Makna Kata",
		"Informasi Tersirat",
		"Kesimpulan Bacaan",
		"Tujuan Penulis",
		"Perbandingan Teks",
		"Evaluasi Argumen",
		"Analisis Wacana",
		"Interpretasi Kritis",
	],
	"LBE": [
		"Basic Vocabulary",
		"Basic Grammar",
		"Reading Comprehension",
		"Main Idea",
		"Contextual Meaning",
		"Text Inference",
		"Author Purpose",
		"Text Comparison",
		"Argument Analysis",
		"Advanced Reading",
		"Critical Interpretation",
	],
	"PM": [
		"Operasi Kontekstual",
		"Aritmetika Sosial",
		"Perbandingan Senilai",
		"Pemodelan Matematika",
		"Persamaan Kontekstual",
		"Interpretasi Grafik",
		"Statistika Terapan",
		"Peluang Kontekstual",
		"Geometri Terapan",
		"Pemecahan Masalah",
		"Optimasi Matematis",
	],
}

const BIMBEL_OPTIONS: Dictionary = {
	"ruangbelajar": {
		"name": "RuangBelajar — Online",
		"cost": 150000,
		"duration_days": 14,
		"study_bonus": 1,
		"study_location": "anywhere",
		"stamina_cost_multiplier": 0.9,
		"stress_multiplier": 1.0,
		"bonus_subtests": [],
		"pros": [
			"Bisa belajar dari mana saja.",
			"Biaya stamina belajar 10% lebih hemat.",
			"Bonus +1 poin belajar.",
		],
		"cons": ["Bonus lebih kecil daripada les offline."],
	},
	"ganeshapro": {
		"name": "Ganesha Pro — Reguler",
		"cost": 350000,
		"duration_days": 14,
		"study_bonus": 2,
		"study_location": "bimbel",
		"stamina_cost_multiplier": 1.1,
		"stress_multiplier": 1.0,
		"bonus_subtests": [],
		"pros": [
			"Bonus +2 poin belajar untuk semua subtes di Bimbel.",
			"Program reguler yang seimbang.",
		],
		"cons": ["Latihan di Bimbel sedikit lebih menguras stamina."],
	},
	"intensif": {
		"name": "IntenSif — Kilat",
		"cost": 600000,
		"duration_days": 14,
		"study_bonus": 3,
		"study_location": "bimbel",
		"stamina_cost_multiplier": 1.0,
		"stress_multiplier": 1.1,
		"bonus_subtests": ["PK", "PM", "LBE"],
		"pros": [
			"Bonus +3 poin belajar di Bimbel.",
			"Bonus ekstra untuk PK, PM, dan LBE.",
		],
		"cons": ["Stres belajar di Bimbel meningkat 10% lebih cepat."],
	},
}

var player_name: String = ""
var player_gender: String = "male":
	set(value):
		player_gender = "female" if value.strip_edges().to_lower() == "female" else "male"
var origin_id: String = "ambis"
var origin_title: String = ""
var selected_majors: Array[Dictionary] = []
var snbt_ptns: Array[Dictionary] = []
var snbt_data_loaded: bool = false
var active_bimbel_id: String = ""
var bimbel_days_left: int = 0
var gym_membership_days_left: int = 0
var gym_membership_tier: String = ""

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
var stamina: int = MAX_STAMINA:
	set(value):
		stamina = clampi(value, 0, MAX_STAMINA)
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
var subtest_levels: Dictionary = {}
var subtest_exp: Dictionary = {}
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


func _ready() -> void:
	load_snbt_data()


func load_snbt_data() -> bool:
	var last_error := "SNBT data file was not found in the supported locations."
	for data_path in SNBT_DATA_PATHS:
		if not FileAccess.file_exists(data_path):
			continue

		var file := FileAccess.open(data_path, FileAccess.READ)
		if file == null:
			last_error = "Unable to open SNBT data file: %s" % data_path
			continue

		var parser := JSON.new()
		var parse_error := parser.parse(file.get_as_text())
		if parse_error != OK:
			last_error = (
				"Invalid SNBT JSON in %s at line %d: %s"
				% [data_path, parser.get_error_line(), parser.get_error_message()]
			)
			continue

		var root: Variant = parser.data
		if not (root is Dictionary):
			last_error = "SNBT data root must be a JSON object: %s" % data_path
			continue

		var raw_ptns: Variant = _get_data_field(
			root, ["ptn", "ptns", "universities", "institutions"]
		)
		if not (raw_ptns is Array):
			last_error = "SNBT data has no PTN array: %s" % data_path
			continue

		var loaded_ptns: Array[Dictionary] = []
		for raw_ptn: Variant in raw_ptns:
			if not (raw_ptn is Dictionary):
				continue

			var ptn_flag: Variant = _get_data_field(
				raw_ptn, ["jalur_snbt", "snbt", "is_snbt"]
			)
			if ptn_flag != null and not _data_value_is_true(ptn_flag):
				continue

			var ptn_name_value: Variant = _get_data_field(
				raw_ptn, ["nama", "name", "ptn_name", "university"]
			)
			var raw_programs: Variant = _get_data_field(
				raw_ptn, ["prodi", "programs", "program_studi", "majors"]
			)
			if ptn_name_value == null:
				continue
			var ptn_name := str(ptn_name_value).strip_edges()
			if ptn_name.is_empty() or not (raw_programs is Array):
				continue

			var programs: Array[Dictionary] = []
			for raw_program: Variant in raw_programs:
				if not (raw_program is Dictionary):
					continue

				var program_route_value: Variant = _get_data_field(
					raw_program, ["jalur", "route", "admission_path"]
				)
				var program_route := ""
				if program_route_value != null:
					program_route = str(program_route_value).strip_edges().to_upper()
				if not program_route.is_empty() and not program_route.contains("SNBT"):
					continue

				var program_name_value: Variant = _get_data_field(
					raw_program, ["nama", "name", "program_name", "prodi_name"]
				)
				if program_name_value == null:
					continue
				var program_name := str(program_name_value).strip_edges()
				var degree := _normalize_degree(
					str(
						_get_data_field(
							raw_program, ["jenjang", "degree", "level", "degree_level"]
						)
					)
				)
				var grade_value: Variant = _get_data_field(
					raw_program,
					["passing_grade", "passinggrade", "pass_grade", "pg"]
				)
				if (
					program_name.is_empty()
					or not ["S1", "D3", "D4"].has(degree)
					or grade_value == null
					or int(grade_value) <= 0
				):
					continue

				programs.append({
					"id": str(
						_get_data_field(
							raw_program, ["id", "prodi_id", "program_id"],
							program_name
						)
					),
					"kode": str(
						_get_data_field(raw_program, ["kode", "code", "program_code"], "")
					),
					"name": program_name,
					"jenjang": degree,
					"degree": degree,
					"passing_grade": int(grade_value),
				})

			if programs.is_empty():
				continue
			loaded_ptns.append({
				"id": str(
					_get_data_field(raw_ptn, ["id", "ptn_id", "kode"], ptn_name)
				),
				"name": ptn_name,
				"prodi": programs,
			})

		if loaded_ptns.is_empty():
			last_error = "No valid SNBT PTNs or programs were found in %s." % data_path
			continue

		snbt_ptns = loaded_ptns
		snbt_data_loaded = true
		return true

	push_error(last_error)
	snbt_ptns.clear()
	snbt_data_loaded = false
	return false


func get_snbt_ptns() -> Array[Dictionary]:
	return snbt_ptns.duplicate()


func get_snbt_programs(ptn_id: String) -> Array[Dictionary]:
	for ptn in snbt_ptns:
		if str(ptn.get("id", "")) == ptn_id:
			var programs: Array[Dictionary] = ptn.get("prodi", [])
			return programs.duplicate()
	return []


func _get_data_field(
	record: Dictionary, aliases: Array[String], fallback: Variant = null
) -> Variant:
	for alias in aliases:
		if record.has(alias):
			return record[alias]

	for key in record:
		var normalized_key := _normalize_field_name(str(key))
		for alias in aliases:
			if normalized_key == _normalize_field_name(alias):
				return record[key]
	return fallback


func _normalize_field_name(field_name: String) -> String:
	return field_name.to_lower().replace("_", "").replace("-", "").replace(" ", "")


func _data_value_is_true(value: Variant) -> bool:
	if value is bool:
		return value
	return not ["", "0", "false", "no", "tidak"].has(str(value).strip_edges().to_lower())


func _normalize_degree(value: String) -> String:
	var degree := value.strip_edges().to_upper().replace("-", "")
	if degree.contains("S1") or degree == "SARJANA":
		return "S1"
	if degree.contains("D3") or degree.contains("DIII"):
		return "D3"
	if degree.contains("D4") or degree.contains("DIV"):
		return "D4"
	return degree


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


func get_subtest_topic(subtest: String, level: int) -> String:
	var topics: Array = SUBTEST_TOPICS.get(subtest, [])
	if topics.is_empty():
		push_warning("No study topics are defined for UTBK subtest: %s" % subtest)
		return "Topik belum tersedia"

	var topic_index := clampi(level, 0, 10)
	if topic_index >= topics.size():
		push_warning("UTBK topic mapping is incomplete for subtest: %s" % subtest)
		return "Topik belum tersedia"
	return str(topics[topic_index])


func get_active_bimbel_option() -> Dictionary:
	var package_id := active_bimbel_id
	match package_id:
		"ruang_belajar":
			package_id = "ruangbelajar"
		"ganesha_pro":
			package_id = "ganeshapro"
	if bimbel_days_left <= 0 or not BIMBEL_OPTIONS.has(package_id):
		return {}
	return BIMBEL_OPTIONS[package_id]


func get_active_bimbel_study_bonus(subtest_code: String, location: String) -> int:
	var option := get_active_bimbel_option()
	if option.is_empty():
		return 0
	var study_location := str(option.get("study_location", "bimbel"))
	if study_location != "anywhere" and location != study_location:
		return 0

	var bonus := int(option.get("study_bonus", 0))
	var bonus_subtests: Array = option.get("bonus_subtests", [])
	if bonus_subtests.has(subtest_code):
		bonus += 1
	return bonus


func advance_subscription_days(days: int = 1) -> void:
	var elapsed_days := maxi(0, days)
	if elapsed_days == 0:
		return

	bimbel_days_left = maxi(0, bimbel_days_left - elapsed_days)
	if bimbel_days_left == 0:
		active_bimbel_id = ""
	gym_membership_days_left = maxi(
		0, gym_membership_days_left - elapsed_days
	)
	if gym_membership_days_left == 0:
		gym_membership_tier = ""


func train_subtest(subtest_code: String, base_gain: int) -> Dictionary:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return {}
	if not subtest_scores.has(subtest_code) or not subtest_spread.has(subtest_code):
		push_error("UTBK subtest state is not initialized: %s" % subtest_code)
		return {}

	var previous_score := clampi(
		int(subtest_scores[subtest_code]),
		MIN_SUBTEST_SCORE,
		MAX_SUBTEST_SCORE
	)
	var new_score := clampi(
		previous_score + base_gain,
		MIN_SUBTEST_SCORE,
		MAX_SUBTEST_SCORE
	)
	subtest_scores[subtest_code] = new_score
	subtest_spread[subtest_code] = maxi(4, int(subtest_spread[subtest_code]) - 2)
	skor_to = _get_subtest_average_score()
	var prediction := get_subtest_range(subtest_code)
	return {
		"min": prediction.x,
		"max": prediction.y,
		"gain": new_score - previous_score,
	}


func get_subtest_range(subtest_code: String) -> Vector2i:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return Vector2i.ZERO
	if not subtest_scores.has(subtest_code) or not subtest_spread.has(subtest_code):
		push_error("UTBK subtest state is not initialized: %s" % subtest_code)
		return Vector2i.ZERO

	var score := clampi(
		int(subtest_scores[subtest_code]),
		MIN_SUBTEST_SCORE,
		MAX_SUBTEST_SCORE
	)
	subtest_scores[subtest_code] = score
	var spread := int(subtest_spread[subtest_code])
	return Vector2i(
		clampi(score - spread, MIN_SUBTEST_SCORE, MAX_SUBTEST_SCORE),
		MAX_SUBTEST_SCORE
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
	subtest_levels.clear()
	subtest_exp.clear()
	for subtest_code in SUBTEST_INFO:
		subtest_scores[subtest_code] = 325 + randi_range(-10, 10)
		subtest_spread[subtest_code] = 24
		subtest_levels[subtest_code] = 0
		subtest_exp[subtest_code] = 0
	skor_to = _get_subtest_average_score()


func _get_subtest_average_score() -> int:
	var total := 0
	for subtest_code in SUBTEST_INFO:
		var score := clampi(
			int(subtest_scores.get(subtest_code, MIN_SUBTEST_SCORE)),
			MIN_SUBTEST_SCORE,
			MAX_SUBTEST_SCORE
		)
		subtest_scores[subtest_code] = score
		total += score
	return roundi(float(total) / SUBTEST_INFO.size())


func _sync_subtests_to_overall_score() -> void:
	var score_offset := skor_tryout - _get_subtest_average_score()
	for subtest_code in SUBTEST_INFO:
		subtest_scores[subtest_code] = clampi(
			int(subtest_scores[subtest_code]) + score_offset,
			MIN_SUBTEST_SCORE,
			MAX_SUBTEST_SCORE
		)
	skor_tryout = _get_subtest_average_score()


func get_skill_level(category: String) -> int:
	if not skill_levels.has(category):
		push_error("Unknown skill category: %s" % category)
		return 0
	return clampi(int(skill_levels[category]), 0, 10)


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


func migrate_legacy_subtest_progress(
	legacy_skill_levels: Dictionary = {},
	legacy_skill_exp: Dictionary = {}
) -> void:
	var source_levels := legacy_skill_levels
	var source_exp := legacy_skill_exp
	if source_levels.is_empty():
		source_levels = skill_levels
	if source_exp.is_empty():
		source_exp = skill_exp

	var legacy_level := clampi(int(source_levels.get("book", 0)), 0, 10)
	var legacy_exp := maxi(0, int(source_exp.get("book", 0)))
	while legacy_level < 10:
		var legacy_required := get_skill_exp_needed(legacy_level)
		if legacy_exp < legacy_required:
			break
		legacy_exp -= legacy_required
		legacy_level += 1
	if legacy_level >= 10:
		legacy_exp = 0

	for raw_subtest_code in SUBTEST_INFO:
		var subtest_code := str(raw_subtest_code)
		if not subtest_levels.has(subtest_code):
			subtest_levels[subtest_code] = legacy_level
		else:
			subtest_levels[subtest_code] = clampi(
				int(subtest_levels[subtest_code]), 0, 10
			)

		var level := int(subtest_levels[subtest_code])
		if not subtest_exp.has(subtest_code):
			subtest_exp[subtest_code] = legacy_exp if level == legacy_level else 0
		if level >= 10:
			subtest_exp[subtest_code] = 0
		else:
			subtest_exp[subtest_code] = clampi(
				int(subtest_exp[subtest_code]),
				0,
				maxi(0, get_skill_exp_needed(level) - 1)
			)


func get_subtest_level(subtest_code: String) -> int:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return 0
	migrate_legacy_subtest_progress()
	return int(subtest_levels[subtest_code])


func get_subtest_exp(subtest_code: String) -> int:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return 0
	migrate_legacy_subtest_progress()
	return int(subtest_exp[subtest_code])


func get_subtest_exp_required(subtest_code: String) -> int:
	var level := get_subtest_level(subtest_code)
	if level >= 10:
		return 0
	return get_skill_exp_needed(level)


func add_skill_exp(category: String, amount: int) -> bool:
	return _add_exp_to_track(
		skill_levels,
		skill_exp,
		category,
		amount,
		"skill category"
	)


func add_subtest_exp(subtest_code: String, amount: int) -> bool:
	if not SUBTEST_INFO.has(subtest_code):
		push_error("Unknown UTBK subtest code: %s" % subtest_code)
		return false
	migrate_legacy_subtest_progress()
	return _add_exp_to_track(
		subtest_levels,
		subtest_exp,
		subtest_code,
		amount,
		"UTBK subtest"
	)


func _add_exp_to_track(
	levels: Dictionary,
	exp_by_key: Dictionary,
	key: String,
	amount: int,
	track_name: String
) -> bool:
	if not levels.has(key) or not exp_by_key.has(key):
		push_error("Unknown %s progress key: %s" % [track_name, key])
		return false
	if amount <= 0:
		push_error("EXP amount must be positive for %s progress." % track_name)
		return false

	var level := clampi(int(levels[key]), 0, 10)
	if level >= 10:
		levels[key] = 10
		exp_by_key[key] = 0
		return false
	exp_by_key[key] = maxi(0, int(exp_by_key[key])) + amount
	var leveled_up := false
	while level < 10:
		var required := get_skill_exp_needed(level)
		if int(exp_by_key[key]) < required:
			break
		exp_by_key[key] = int(exp_by_key[key]) - required
		level += 1
		leveled_up = true
	levels[key] = level
	if level >= 10:
		exp_by_key[key] = 0
	return leveled_up


func get_stamina_cost_multiplier() -> float:
	var exercise_progress := get_exercise_progress_ratio()
	return clampf(
		lerpf(
			EXERCISE_STAMINA_MULTIPLIER_LEVEL_0,
			EXERCISE_STAMINA_MULTIPLIER_FLOOR,
			exercise_progress
		),
		EXERCISE_STAMINA_MULTIPLIER_FLOOR,
		EXERCISE_STAMINA_MULTIPLIER_LEVEL_0
	)


func get_exercise_progress_ratio() -> float:
	var muscle_level := clampi(get_skill_level("muscle"), 0, 10)
	if muscle_level >= 10:
		return 1.0
	var required_exp := get_skill_exp_needed(muscle_level)
	if required_exp <= 0:
		return float(muscle_level) / 10.0
	var current_exp := clampi(get_skill_exp("muscle"), 0, required_exp)
	return clampf(
		(float(muscle_level) + float(current_exp) / required_exp) / 10.0,
		0.0,
		1.0
	)


func get_exercise_stamina_discount_percent() -> int:
	var discount := 1.0 - (
		get_stamina_cost_multiplier() / EXERCISE_STAMINA_MULTIPLIER_LEVEL_0
	)
	return roundi(clampf(discount, 0.0, 1.0) * 100.0)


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


func apply_event_stats(stats: Dictionary) -> void:
	var previous_stamina := stamina
	var previous_fokus := fokus
	var previous_stress := stress
	var previous_uang := uang_saku

	for stat_name in stats:
		var raw_amount: Variant = stats[stat_name]
		if not (raw_amount is int or raw_amount is float):
			push_warning("Ignoring non-numeric story stat '%s'." % str(stat_name))
			continue

		var amount := int(raw_amount)
		match str(stat_name):
			"stamina":
				stamina = clampi(stamina + amount, 0, MAX_STAMINA)
			"fokus":
				fokus = clampi(fokus + amount, 0, 100)
			"stress":
				stress = clampi(stress + amount, 0, 100)
			"uang":
				uang_saku = maxi(0, uang_saku + amount)
			_:
				push_warning("Ignoring unknown story stat '%s'." % str(stat_name))

	daily_delta["stamina"] += stamina - previous_stamina
	daily_delta["fokus"] += fokus - previous_fokus
	daily_delta["stress"] += stress - previous_stress
	daily_delta["uang"] += uang_saku - previous_uang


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
	var previous_fokus := fokus
	var previous_stress := stress

	if max_stam_d != 0:
		push_warning(
			"Ignoring max stamina change (%d); the cap is fixed at %d."
			% [max_stam_d, MAX_STAMINA]
		)
	skor_tryout += skor_d
	stamina = clampi(stamina + stam_d, 0, MAX_STAMINA)
	fokus = clampi(fokus + fok_d, 0, 100)
	stress = clampi(stress + str_d, 0, 100)
	uang_saku += uang_d

	daily_delta["skor"] += skor_d
	daily_delta["stamina"] += stamina - previous_stamina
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
			uang_saku = 35000
		"warnet":
			stamina = MAX_STAMINA
			fokus = 80
			skor_tryout = 420
	_sync_subtests_to_overall_score()


func _reset_core_stats() -> void:
	current_day = -2 
	max_days = 100
	stamina = MAX_STAMINA
	fokus = 70
	stress = 10
	uang_saku = 50000
	skor_tryout = 450
	active_bimbel_id = ""
	bimbel_days_left = 0
	gym_membership_days_left = 0
	gym_membership_tier = ""
	_reset_subtest_state()
	skill_levels = {"book": 0, "muscle": 0, "coin": 0}
	skill_exp = {"book": 0, "muscle": 0, "coin": 0}
