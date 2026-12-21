extends Node

var npc_affinity := {
	"sohib": 0,     # Rara (MC cowok) / Raka (MC cewek)
	"rival": 0,     # Nadia (MC cowok) / Nathan (MC cewek)
	"osis": 0,      # Clara (MC cowok) / Calvin (MC cewek)
	"ibu": 0,
	"pak_budi": 0
}

var story_flags := {
	"ikut_grup_raka": false,
	"twist_ortu_kebuka": false,
	"twist_nadia_kebuka": false,
	"bonus_to_bimbel": false,
	"dilema_panitia_selesai": false
}

var triggered_events: Array[String] = []

func reset_story() -> void:
	for key in npc_affinity.keys():
		npc_affinity[key] = 0
	for key in story_flags.keys():
		story_flags[key] = false
	triggered_events.clear()

func get_npc_name(slot: String) -> String:
	var is_mc_male: bool = true
	if "player_gender" in GameData:
		is_mc_male = (GameData.player_gender == "male")
	match slot:
		"sohib":
			return "Rara" if is_mc_male else "Raka"
		"rival":
			return "Nadia" if is_mc_male else "Nathan"
		"osis":
			return "Clara" if is_mc_male else "Calvin"
		"ibu":
			return "Ibu"
		"pak_budi":
			return "Pak Budi"
	return slot

func get_npc_sprite_key(slot: String, expression: String) -> String:
	var is_mc_male: bool = true
	if "player_gender" in GameData:
		is_mc_male = (GameData.player_gender == "male")
	var npc_id := slot
	match slot:
		"sohib":
			npc_id = "rara" if is_mc_male else "raka"
		"rival":
			npc_id = "nadia" if is_mc_male else "nathan"
		"osis":
			npc_id = "clara" if is_mc_male else "calvin"
	return "%s_%s" % [npc_id, expression]

func format_text(raw_text: String) -> String:
	var mc_name: String = "Kamu"
	if "player_name" in GameData and str(GameData.player_name) != "":
		mc_name = str(GameData.player_name)
	return raw_text \
		.replace("{sohib}", get_npc_name("sohib")) \
		.replace("{rival}", get_npc_name("rival")) \
		.replace("{osis}", get_npc_name("osis")) \
		.replace("{nama_mc}", mc_name) \
		.replace("{target_pilihan_1}", get_choice_one_target_text())

func get_choice_one_target_text() -> String:
	if GameData.selected_majors.is_empty():
		return "target yang kuimpikan"
	var choice_one: Dictionary = GameData.selected_majors[0]
	var university := str(choice_one.get("ptn", "")).strip_edges()
	var program := str(choice_one.get("prodi", "")).strip_edges()
	if university.is_empty() and program.is_empty():
		return "target yang kuimpikan"
	if university.is_empty():
		return program
	if program.is_empty():
		return university
	return "%s di %s" % [program, university]

func add_affinity(slot: String, amount: int) -> void:
	if npc_affinity.has(slot):
		npc_affinity[slot] += amount

func apply_choice_effects(choice: Dictionary) -> void:
	var aff: Dictionary = choice.get("affinity", {})
	for slot in aff.keys():
		add_affinity(slot, int(aff[slot]))

	var flags: Dictionary = choice.get("flags", {})
	for flag_name in flags.keys():
		if story_flags.has(flag_name):
			story_flags[flag_name] = bool(flags[flag_name])

	var stats: Dictionary = choice.get("stats", {})
	if "apply_event_stats" in GameData:
		GameData.apply_event_stats(stats)

func get_event_for_day(day: int) -> Dictionary:
	for event_id in EVENTS.keys():
		var ev: Dictionary = EVENTS[event_id]
		if ev["day"] == day and not triggered_events.has(event_id):
			return ev
	return {}

func mark_event_triggered(event_id: String) -> void:
	if not triggered_events.has(event_id):
		triggered_events.append(event_id)

const EVENTS := {
	"day_1_prologue": {
		"id": "day_1_prologue",
		"day": 1,
		"title": "Awal Perjuangan",
		"allow_skip": true,
		"lines": [
			{
				"speaker": "{nama_mc}",
				"text": "Dulu, selama SMA, aku lebih sering jadi penonton. Lomba atau kompetisi? Jarang sekali kuikuti.",
				"mc_expression": "normal"
			},
			{
				"speaker": "{nama_mc}",
				"text": "Belajarku juga nggak pernah konsisten; sering kubilang nanti, lalu besoknya mengulang alasan yang sama.",
				"mc_expression": "normal"
			},
			{
				"speaker": "{nama_mc}",
				"text": "Sampai akhirnya aku sadar: UTBK tinggal H-100. Waktu yang tersisa tak sepanjang yang kubayangkan.",
				"mc_expression": "stressed"
			},
			{
				"speaker": "{nama_mc}",
				"text": "Pilihan pertamaku adalah {target_pilihan_1}. Aku ingin membuktikan bahwa tujuan itu bukan sekadar angan.",
				"mc_expression": "normal"
			},
			{
				"speaker": "{nama_mc}",
				"text": "Tiap subtes punya levelnya sendiri menuju skor 1000, sementara stamina mentok di 100. Aku harus mengatur tenaga dan belajar sedikit demi sedikit.",
				"mc_expression": "focused"
			},
			{
				"speaker": "{nama_mc}",
				"text": "RuangBelajar jadi teman uji cobaku sampai Hari 14. Mulai hari ini: aku nggak bisa terus begini.",
				"mc_expression": "focused"
			}
		],
		"choices": []
	},
	"hari_28_dilema_panitia": {
		"id": "hari_28_dilema_panitia",
		"day": 28,
		"title": "Dilema Panitia",
		"npc_slot": "osis",
		"npc_expression": "stressed",
		"mc_expression": "normal",
		"lines": [
			{
				"speaker": "{osis}",
				"text": "Eh, untung ketemu! Kamu masih luang nggak habis jam pelajaran? Panitia perpisahan lagi kurang orang banget buat beresin proposal, dan aku nggak enak mau nolak..."
			}
		],
		"choices": [
			{
				"text": "Boleh. Sini aku bantu bentar, habis itu baru aku lanjut belajar.",
				"reply_speaker": "{osis}",
				"reply_text": "(Senyum lega) Seriusan? Makasih banget! Nanti aku traktir es teh di kantin deh.",
				"npc_expression": "happy",
				"mc_expression": "happy",
				"affinity": {"osis": 3},
				"stats": {"stamina": -10, "stress": -5},
				"flags": {"dilema_panitia_selesai": true}
			},
			{
				"text": "Maaf banget, hari ini aku lagi kejar target drilling soal.",
				"reply_speaker": "{osis}",
				"reply_text": "(Senyum tipis) Oh, nggak apa-apa kok! Semangat ya UTBK-nya.",
				"npc_expression": "normal",
				"mc_expression": "focused",
				"affinity": {"osis": -1},
				"stats": {"fokus": 5},
				"flags": {"dilema_panitia_selesai": true}
			},
			{
				"text": "Kamu kelihatan capek banget. Istirahat dulu, biar aku bantu atur pembagian tugasnya.",
				"reply_speaker": "{osis}",
				"reply_text": "(Terdiam sebentar) ...Makasih ya. Rasanya jarang ada yang sadar aku juga bisa capek.",
				"npc_expression": "sad",
				"mc_expression": "normal",
				"affinity": {"osis": 5},
				"stats": {"stress": -5},
				"flags": {"dilema_panitia_selesai": true}
			}
		]
	},

	"hari_42_bocoran_alumni": {
		"id": "hari_42_bocoran_alumni",
		"day": 42,
		"title": "Bocoran Alumni",
		"npc_slot": "sohib",
		"npc_expression": "smug",
		"mc_expression": "normal",
		"lines": [
			{
				"speaker": "{sohib}",
				"text": "Eh, ada grup belajar eksklusif dari alumni nih. Katanya mereka punya bocoran pola soal yang pasti keluar tahun ini. Iurannya cuma Rp 25.000, gas bareng yuk?"
			}
		],
		"choices": [
			{
				"text": "Gass! Lumayan buat pegangan.",
				"reply_speaker": "{sohib}",
				"reply_text": "Mantap! Kita bagi dua ya aksesnya.",
				"npc_expression": "happy",
				"mc_expression": "happy",
				"affinity": {"sohib": 2},
				"stats": {"uang": -25000},
				"flags": {"ikut_grup_raka": true}
			},
			{
				"text": "Skip dulu deh. Mending bahas soal resmi aja, takutnya malah zonk.",
				"reply_speaker": "{sohib}",
				"reply_text": "Yah, yaudah sih. Gua coba sendiri aja kali ya...",
				"npc_expression": "normal",
				"mc_expression": "focused",
				"affinity": {"sohib": -1},
				"stats": {"fokus": 5},
				"flags": {}
			},
			{
				"text": "Jangan ikut gituan. Kalau nipu, duit ilang malah bikin panik.",
				"reply_speaker": "{sohib}",
				"reply_text": "Hmm... bener juga sih kata lu. Yaudah kita latihan bareng aja di kelas.",
				"npc_expression": "stressed",
				"mc_expression": "normal",
				"affinity": {"sohib": 3},
				"stats": {"fokus": 5},
				"flags": {}
			}
		]
	},

	"hari_55_surat_meja_makan": {
		"id": "hari_55_surat_meja_makan",
		"day": 55,
		"trigger_hour": 20,
		"title": "Surat di Meja Makan",
		"background_key": "home_dining_night",
		"npc_slot": "ibu",
		"npc_expression": "forced_smile",
		"mc_expression": "tired",
		"lines": [
			{
				"speaker": "Narator",
				"text": "Jam 23:15. Kamu turun ke dapur buat ambil air minum. Di meja makan terlihat beberapa amplop tagihan, dan suara Ibu berbisik lewat telepon."
			},
			{
				"speaker": "Ibu",
				"text": "Iya Pak, usahanya bulan ini memang seret banget... Jangan sampai {nama_mc} tahu ya, dia bentar lagi UTBK."
			},
			{
				"speaker": "Ibu",
				"text": "Eh, belum tidur, Nak? Maaf ya Ibu bikin berisik."
			}
		],
		"choices": [
			{
				"text": "Oh, cuma haus kok, Bu. Aku balik ke kamar duluan ya.",
				"reply_speaker": "Ibu",
				"reply_text": "Iya, istirahat ya. Jangan begadang terus.",
				"npc_expression": "forced_smile",
				"mc_expression": "stressed",
				"affinity": {"ibu": 0},
				"stats": {"stress": 15},
				"flags": {"twist_ortu_kebuka": true}
			},
			{
				"text": "(Peluk Ibu) Bu, aku udah dengar semuanya. Besok aku tambah shift di tempat Pak Budi ya.",
				"reply_speaker": "Ibu",
				"reply_text": "(Mata berkaca-kaca) Jangan dipaksain sampai sakit ya... Makasih udah ngerti, Nak.",
				"npc_expression": "touched",
				"mc_expression": "focused",
				"affinity": {"ibu": 3},
				"stats": {"stress": 5},
				"flags": {"twist_ortu_kebuka": true}
			},
			{
				"text": "Bu, jujur aja... kalau kondisi lagi berat, aku tetap kejar pilihan pertama atau cari yang aman?",
				"reply_speaker": "Ibu",
				"reply_text": "Kamu kejar dulu apa yang kamu mau. Kita cari jalannya bareng-bareng. Ibu nggak mau kamu nyesel.",
				"npc_expression": "touched",
				"mc_expression": "normal",
				"affinity": {"ibu": 4},
				"stats": {"stress": 10},
				"flags": {"twist_ortu_kebuka": true}
			}
		]
	},

	"hari_65_rahasia_rival": {
		"id": "hari_65_rahasia_rival",
		"day": 65,
		"title": "Rahasia di Bimbel",
		"npc_slot": "rival",
		"npc_expression": "shocked",
		"mc_expression": "focused",
		"lines": [
			{
				"speaker": "{rival}",
				"text": "Skor Literasimu naik dikit, tapi Penalaran Kuantitatif masih ceroboh. Besok jangan banyak alasan, latihan lagi."
			},
			{
				"speaker": "Narator",
				"text": "{rival} bergegas ke toilet. Dari tasnya yang terbuka, sebuah map bening jatuh: 'SURAT KONFIRMASI PENERIMAAN BEASISWA — JALUR PRESTASI INTERNASIONAL.'"
			},
			{
				"speaker": "{rival}",
				"text": "...Ketahuan ya. Aku tahu kamu gampang santai kalau nggak ada saingan. Makanya aku sengaja nggak bilang... takut kamu jadi lembek kalau tahu aku nggak ikut UTBK bareng."
			}
		],
		"choices": [
			{
				"text": "Harusnya kamu jujur dari awal. Aku berasa kayak bahan eksperimen doang.",
				"reply_speaker": "{rival}",
				"reply_text": "(Menunduk) Maaf... Kalau gitu mulai besok kamu belajar sendiri aja.",
				"npc_expression": "sad",
				"mc_expression": "stressed",
				"affinity": {"rival": -2},
				"stats": {"stress": 10},
				"flags": {"twist_nadia_kebuka": true}
			},
			{
				"text": "(Ketawa kecil) Pantesan galak banget. Makasih ya... gara-gara kamu aku jadi nggak males-malesan.",
				"reply_speaker": "{rival}",
				"reply_text": "(Senyum tipis) Hmm... jangan besar kepala dulu. H-35 masih panjang.",
				"npc_expression": "happy",
				"mc_expression": "happy",
				"affinity": {"rival": 4},
				"stats": {"fokus": 15, "stress": -10},
				"flags": {"twist_nadia_kebuka": true}
			},
			{
				"text": "Kalau gitu, tetap jadi mentor aku sampai H-1 ya. Aku janji tembus pilihan pertamaku.",
				"reply_speaker": "{rival}",
				"reply_text": "Deal. Tapi syaratnya nggak ada kata nyerah.",
				"npc_expression": "happy",
				"mc_expression": "focused",
				"affinity": {"rival": 5},
				"stats": {},
				"flags": {"twist_nadia_kebuka": true, "bonus_to_bimbel": true}
			}
		]
	}
}
