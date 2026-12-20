extends Node

const MIN_LINEAR_VOLUME := 0.0001
const MIN_VOLUME_DB := -80.0
const SWITCH_FADE_SECONDS := 0.35

var _player: AudioStreamPlayer
var _bgm_volume: float = 0.7
var _current_track_path: String = ""
var _pending_track_path: String = ""
var _pending_stream: AudioStreamMP3
var _switch_tween: Tween
var _is_fading_in: bool = false


func _ready() -> void:
	_player = AudioStreamPlayer.new()
	_player.name = "BGMPlayer"
	_player.volume_db = _volume_to_db()
	add_child(_player)


func play_bgm(track_path: String) -> void:
	if track_path.is_empty():
		push_warning("Cannot play BGM from an empty path.")
		return
	if (
		track_path == _current_track_path
		and is_instance_valid(_player)
		and _player.playing
	):
		_cancel_switch_tween()
		_pending_stream = null
		_pending_track_path = ""
		_is_fading_in = false
		_player.volume_db = _volume_to_db()
		return
	if not ResourceLoader.exists(track_path):
		push_warning("BGM track is unavailable: %s" % track_path)
		return

	var stream := load(track_path) as AudioStreamMP3
	if stream == null:
		push_warning("BGM track could not be loaded: %s" % track_path)
		return
	stream.loop = true

	_cancel_switch_tween()
	_pending_stream = stream
	_pending_track_path = track_path
	_is_fading_in = false
	if _player.playing:
		_switch_tween = create_tween()
		_switch_tween.set_trans(Tween.TRANS_SINE)
		_switch_tween.tween_property(
			_player, "volume_db", MIN_VOLUME_DB, SWITCH_FADE_SECONDS
		)
		_switch_tween.tween_callback(_start_pending_track)
	else:
		_start_pending_track()


func set_bgm_volume(linear_volume: float) -> void:
	_bgm_volume = clampf(linear_volume, 0.0, 1.0)
	if not is_instance_valid(_player):
		return
	if _is_fading_in:
		_cancel_switch_tween()
		_fade_in_current_track()
	elif _pending_stream == null:
		_player.volume_db = _volume_to_db()


func get_bgm_volume() -> float:
	return _bgm_volume


func _start_pending_track() -> void:
	if _pending_stream == null or _pending_track_path.is_empty():
		return

	var next_stream := _pending_stream
	_current_track_path = _pending_track_path
	_pending_stream = null
	_pending_track_path = ""
	_player.stop()
	_player.stream = next_stream
	_player.volume_db = MIN_VOLUME_DB
	_player.play()
	_fade_in_current_track()


func _fade_in_current_track() -> void:
	_is_fading_in = true
	_switch_tween = create_tween()
	_switch_tween.set_trans(Tween.TRANS_SINE)
	_switch_tween.tween_property(
		_player, "volume_db", _volume_to_db(), SWITCH_FADE_SECONDS
	)
	_switch_tween.tween_callback(_finish_fade_in)


func _finish_fade_in() -> void:
	_is_fading_in = false
	_switch_tween = null


func _cancel_switch_tween() -> void:
	if _switch_tween != null and _switch_tween.is_running():
		_switch_tween.kill()
	_switch_tween = null


func _volume_to_db() -> float:
	return linear_to_db(maxf(_bgm_volume, MIN_LINEAR_VOLUME))
