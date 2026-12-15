extends Control

# Variabel Status Pemain
var hari: int = 1
var maks_hari: int = 100
var stamina: int = 100
var mental: int = 100
var skor_utbk: int = 400
var uang: int = 50000

# Referensi ke Node UI
@onready var label_hari = $VBoxContainer/LabelHari
@onready var bar_stamina = $VBoxContainer/BarStamina
@onready var bar_mental = $VBoxContainer/BarMental
@onready var label_skor = $VBoxContainer/LabelSkor
@onready var label_log = $VBoxContainer/LabelLog

@onready var btn_belajar = $VBoxContainer/BtnBelajar
@onready var btn_tidur = $VBoxContainer/BtnTidur
@onready var btn_kerja = $VBoxContainer/BtnKerja

func _ready():
	# Menyambungkan tombol ke fungsinya masing-masing
	btn_belajar.pressed.connect(_on_belajar_pressed)
	btn_tidur.pressed.connect(_on_tidur_pressed)
	btn_kerja.pressed.connect(_on_kerja_pressed)
	update_ui()

func update_ui():
	# Membatasi angka stamina & mental agar tetap di antara 0 - 100
	stamina = clamp(stamina, 0, 100)
	mental = clamp(mental, 0, 100)
	
	label_hari.text = "Hari ke-%d / %d | Uang: Rp %d" % [hari, maks_hari, uang]
	bar_stamina.value = stamina
	bar_mental.value = mental
	label_skor.text = "Estimasi Skor UTBK: %d" % skor_utbk

func ganti_hari(pesan_aktivitas: String):
	# Cek jika stamina atau mental habis (tumbang)
	if stamina <= 0 or mental <= 0:
		hari += 2
		stamina = 60
		mental = 60
		uang = max(0, uang - 20000)
		label_log.text = "KAMU TUMBANG & MASUK UGD! Lewat 2 hari dan keluar biaya berobat Rp 20.000."
	else:
		hari += 1
		label_log.text = pesan_aktivitas
		cek_random_event()
	
	# Cek apakah sudah hari UTBK (hari ke-100 selesai)
	if hari > maks_hari:
		akhiri_game()
	else:
		update_ui()

func cek_random_event():
	# 25% peluang muncul kejadian acak setiap ganti hari
	var peluang = randi() % 100
	if peluang < 10:
		mental -= 15
		label_log.text += "\n[EVENT] Ditanya kapan lulus & dibandingin sama anak tetangga! (Mental -15)"
	elif peluang < 20:
		skor_utbk += 10
		mental += 10
		label_log.text += "\n[EVENT] Nemu rangkuman rumus cepat di medsos! (Skor +10, Mental +10)"
	elif peluang < 25:
		uang += 25000
		label_log.text += "\n[EVENT] Dapet transferan uang jajan tambahan dari ortu! (Uang +Rp 25.000)"

func _on_belajar_pressed():
	if stamina < 20:
		label_log.text = "Stamina terlalu rendah buat belajar! Tidur dulu sana."
		return
	
	var tambah_skor = randi_range(8, 16)
	skor_utbk += tambah_skor
	stamina -= 25
	mental -= 15
	ganti_hari("Kamu ngerjain soal Penalaran Kuantitatif seharian. (Skor +%d)" % tambah_skor)

func _on_tidur_pressed():
	stamina += 45
	mental += 25
	ganti_hari("Tidur pulas 8 jam tanpa mikirin tryout. Badan & pikiran segar kembali!")

func _on_kerja_pressed():
	if stamina < 30:
		label_log.text = "Terlalu capek buat ngerjain joki tugas teman!"
		return
		
	stamina -= 30
	mental -= 10
	uang += 35000
	ganti_hari("Berhasil kelarin tugas makalah teman. Lumayan dapet Rp 35.000!")

func akhiri_game():
	btn_belajar.disabled = true
	btn_tidur.disabled = true
	btn_kerja.disabled = true
	label_hari.text = "HARI PENGUMUMAN SNBT!"
	
	if skor_utbk >= 720:
		label_log.text = "SELAMAT! Dengan skor %d, kamu LOLOS Pilihan 1 di PTN Impian!" % skor_utbk
	elif skor_utbk >= 620:
		label_log.text = "ALHAMDULILLAH! Dengan skor %d, kamu lolos di Pilihan 2!" % skor_utbk
	else:
		label_log.text = "MOHON MAAF... Skor %d belum cukup. Saatnya daftar bimbel Gap Year tahun depan!" % skor_utbk
