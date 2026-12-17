
class_name AudioManager
extends Node

var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer


func _ready() -> void:
    music_player = AudioStreamPlayer.new()
    music_player.name = "MusicPlayer"
    add_child(music_player)

    sfx_player = AudioStreamPlayer.new()
    sfx_player.name = "SFXPlayer"
    add_child(sfx_player)


func play_music(stream: AudioStream, volume: float = -8.0) -> void:
    if stream == null:
        return

    music_player.stream = stream
    music_player.volume_db = volume

    if not music_player.playing:
        music_player.play()


func stop_music() -> void:
    music_player.stop()


func play_sfx(stream: AudioStream, volume: float = 0.0) -> void:
    if stream == null:
        return

    sfx_player.stream = stream
    sfx_player.volume_db = volume
    sfx_player.play()


func set_music_volume(value: float) -> void:
    music_player.volume_db = linear_to_db(
        clampf(value, 0.0, 1.0)
    )


func set_sfx_volume(value: float) -> void:
    sfx_player.volume_db = linear_to_db(
        clampf(value, 0.0, 1.0)
    )
