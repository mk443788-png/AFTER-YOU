
class_name EchoManager
extends Node

signal echo_recording_completed
signal echo_playback_started
signal echo_playback_completed

var recorder: EchoRecorder
var echo_player: EchoPlayer

var grid: IsometricGrid
var recording_enabled: bool = true


func setup(
    grid_reference: IsometricGrid,
    recorder_reference: EchoRecorder,
    player_reference: EchoPlayer
) -> void:
    grid = grid_reference
    recorder = recorder_reference
    echo_player = player_reference

    echo_player.setup(grid)

    if not recorder.recording_finished.is_connected(
        _on_recording_finished
    ):
        recorder.recording_finished.connect(
            _on_recording_finished
        )

    if not echo_player.playback_started.is_connected(
        _on_playback_started
    ):
        echo_player.playback_started.connect(
            _on_playback_started
        )

    if not echo_player.playback_finished.is_connected(
        _on_playback_finished
    ):
        echo_player.playback_finished.connect(
            _on_playback_finished
        )


func start_recording(starting_cell: Vector2i) -> bool:
    if not recording_enabled or recorder == null:
        return false

    return recorder.start_recording(starting_cell)


func record_player_position(cell: Vector2i) -> void:
    if recorder == null:
        return

    recorder.record_position(cell)


func update_recording(delta: float) -> void:
    if recorder == null:
        return

    recorder.update_recording(delta)


func stop_recording() -> void:
    if recorder == null:
        return

    recorder.stop_recording()


func play_echo() -> bool:
    if recorder == null or echo_player == null:
        return false

    if not recorder.has_recording():
        return false

    if not echo_player.load_recording(
        recorder.get_recorded_positions()
    ):
        return false

    return echo_player.start_playback()


func stop_echo() -> void:
    if echo_player == null:
        return

    echo_player.stop_playback()


func clear_echo() -> void:
    if recorder != null:
        recorder.clear_recording()

    if echo_player != null:
        echo_player.reset_playback()


func _on_recording_finished() -> void:
    echo_recording_completed.emit()


func _on_playback_started() -> void:
    echo_playback_started.emit()


func _on_playback_finished() -> void:
    echo_playback_completed.emit()
