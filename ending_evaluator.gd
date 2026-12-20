class_name EndingEvaluator
extends RefCounted

const ENDINGS := {
	"true_golden": {
		"id": "true_golden",
		"category": "Good & True",
		"title": "Menembus Langit Pilihan Pertama",
		"subtitle": "True Golden Ending"
	},
	"double_victory": {
		"id": "double_victory",
		"category": "Good & True",
		"title": "Rival yang Nggak Jadi Musuh",
		"subtitle": "Double Victory ({rival})"
	},
	"janji_di_bandara": {
		"id": "janji_di_bandara",
		"category": "Good & True",
		"title": "Janji di Bandara",
		"subtitle": "Long-Distance Secret ({rival})"
	},
	"ketua_wakil_selamanya": {
		"id": "ketua_wakil_selamanya",
		"category": "Good & True",
		"title": "Ketua & Wakil Selamanya",
		"subtitle": "Secret Teamwork ({osis})"
	},
	"orang_di_balik_layar": {
		"id": "orang_di_balik_layar",
		"category": "Good & True",
		"title": "Orang di Balik Layar",
		"subtitle": "Bittersweet ({osis})"
	},
	"realistic": {
		"id": "realistic",
		"category": "Good & True",
		"title": "Aman di Pilihan Cadangan",
		"subtitle": "Realistic Ending"
	},
	"pahlawan_rumah": {
		"id": "pahlawan_rumah",
		"category": "Good & True",
		"title": "Pahlawan Rumah",
		"subtitle": "Family First (Ibu)"
	},
	"hustler": {
		"id": "hustler",
		"category": "Alternative & Secret",
		"title": "Jalur Mandiri & Keringat Sendiri",
		"subtitle": "Hustler Ending"
	},
	"hidden_business": {
		"id": "hidden_business",
		"category": "Alternative & Secret",
		"title": "Pengusaha Muda Bareng Pak Budi",
		"subtitle": "Hidden Business"
	},
	"hidden_organizer": {
		"id": "hidden_organizer",
		"category": "Alternative & Secret",
		"title": "Lebih dari Sekadar Angka",
		"subtitle": "Hidden Organizer ({osis})"
	},
	"gap_year_bersama": {
		"id": "gap_year_bersama",
		"category": "Alternative & Secret",
		"title": "Satu Perjuangan Lagi",
		"subtitle": "Gap Year Bersama"
	},
	"fitness_influencer": {
		"id": "fitness_influencer",
		"category": "Alternative & Secret",
		"title": "Anak Emas Gym",
		"subtitle": "Fitness Influencer"
	},
	"lone_wolf": {
		"id": "lone_wolf",
		"category": "Bad & Comedy",
		"title": "Lolos Tapi Sepi",
		"subtitle": "Lone Wolf Ending"
	},
	"cold_regret": {
		"id": "cold_regret",
		"category": "Bad & Comedy",
		"title": "Patah Hati di Ruang Bimbel",
		"subtitle": "Cold Regret ({rival})"
	},
	"early_burnout": {
		"id": "early_burnout",
		"category": "Bad & Comedy",
		"title": "Tumbang Sebelum Garis Finish",
		"subtitle": "Early Burnout"
	},
	"tragic_comedy": {
		"id": "tragic_comedy",
		"category": "Bad & Comedy",
		"title": "Gara-Gara Bocoran Alumni",
		"subtitle": "Tragic Comedy ({sohib})"
	},
	"tidur_panjang": {
		"id": "tidur_panjang",
		"category": "Bad & Comedy",
		"title": "Tidur Panjang",
		"subtitle": "Slacker Easter Egg"
	},
	"standard_gap_year": {
		"id": "standard_gap_year",
		"category": "Bad & Comedy",
		"title": "Tahun Depan Masih Ada",
		"subtitle": "Standard Gap Year"
	}
}

static func evaluate(ctx: Dictionary) -> Dictionary:
	var skor: int = int(ctx.get("skor_akhir", 0))
	var pg_1: int = int(ctx.get("pg_pilihan_1", 650))
	var pg_2: int = int(ctx.get("pg_pilihan_2", 610))
	var pg_4: int = int(ctx.get("pg_pilihan_4", 550))
	var stress: int = int(ctx.get("stress", 50))
	var stamina: int = int(ctx.get("stamina", 50))
	var uang: int = int(ctx.get("uang", 0))
	var burnout_count: int = int(ctx.get("burnout_count", 0))
	var sleep_ratio: float = float(ctx.get("sleep_ratio", 0.0))
	var gym_max_tier: bool = bool(ctx.get("gym_max_tier", false))
	var lulus_luar_kota: bool = bool(ctx.get("lulus_luar_kota", false))
	var ibu_choice_bc: bool = bool(ctx.get("ibu_choice_bc", false))

	var aff: Dictionary = ctx.get("npc_affinity", {})
	var sohib: int = int(aff.get("sohib", 0))
	var rival: int = int(aff.get("rival", 0))
	var osis: int = int(aff.get("osis", 0))
	var ibu: int = int(aff.get("ibu", 0))
	var pak_budi: int = int(aff.get("pak_budi", 0))

	var flags: Dictionary = ctx.get("story_flags", {})
	var ikut_grup_raka: bool = bool(flags.get("ikut_grup_raka", false))
	var twist_ortu: bool = bool(flags.get("twist_ortu_kebuka", false))
	var twist_nadia: bool = bool(flags.get("twist_nadia_kebuka", false))

	var lolos_1: bool = skor >= pg_1
	var lolos_2: bool = skor >= pg_2
	var lolos_cadangan: bool = (not lolos_1) and (skor >= pg_4)
	var gagal_semua: bool = skor < pg_4
	var gagal_tipis: bool = gagal_semua and (skor >= pg_4 - 35)

	var chosen_id := "standard_gap_year"

	# 1. Kritis / Burnout
	if burnout_count >= 3 or stamina <= 0:
		chosen_id = "early_burnout"
	# 2. Konflik rival & gagal tipis
	elif twist_nadia and rival < 0 and gagal_tipis:
		chosen_id = "cold_regret"
	# 3. Secret & Good Endings (prioritas tinggi)
	elif lolos_1 and rival >= 9 and twist_nadia:
		chosen_id = "double_victory"
	elif lolos_2 and rival >= 10 and twist_nadia and rival >= 0:
		chosen_id = "janji_di_bandara"
	elif lolos_2 and osis >= 8 and stress < 70 and not lulus_luar_kota:
		chosen_id = "ketua_wakil_selamanya"
	elif (lolos_1 or lulus_luar_kota) and osis >= 8 and twist_ortu:
		chosen_id = "orang_di_balik_layar"
	elif twist_ortu and ibu >= 8 and ibu_choice_bc and not lolos_1:
		chosen_id = "pahlawan_rumah"
	elif lolos_1 and stress < 60 and max(sohib, max(rival, max(osis, max(ibu, pak_budi)))) >= 7:
		chosen_id = "true_golden"
	elif (lolos_1 or lolos_2) and sohib < 4 and rival < 4 and osis < 4 and ibu < 4 and pak_budi < 4:
		chosen_id = "lone_wolf"
	elif lolos_cadangan:
		chosen_id = "realistic"
	# 4. Alternative / Secret non-PTN
	elif gagal_semua and uang >= 1000000 and pak_budi >= 10 and twist_ortu:
		chosen_id = "hidden_business"
	elif gagal_semua and osis >= 10:
		chosen_id = "hidden_organizer"
	elif gagal_semua and uang >= 500000 and pak_budi >= 6:
		chosen_id = "hustler"
	elif gagal_semua and (sohib >= 7 or rival >= 7) and stress < 80:
		chosen_id = "gap_year_bersama"
	elif gagal_semua and gym_max_tier and stamina >= 75:
		chosen_id = "fitness_influencer"
	# 5. Comedy / Easter Egg
	elif ikut_grup_raka and gagal_tipis and sohib <= 4:
		chosen_id = "tragic_comedy"
	elif sleep_ratio > 0.40 and gagal_semua:
		chosen_id = "tidur_panjang"

	var result: Dictionary = ENDINGS[chosen_id].duplicate(true)
	result["title"] = StoryEvents.format_text(result["title"])
	result["subtitle"] = StoryEvents.format_text(result["subtitle"])
	return result
