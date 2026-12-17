
class_name EchoRecorder
extends Node

signal recording_started
signal recording_finished
signal recording_cleared

var recorded_positions: Array[Vector2i] = []
var is_recording: bool = false

var recording_duration: float = 0.0

@export var maximum_recording_duration: float = 20.0


func start_recording(starting_cell: Vector2i) -> bool:
    if is_recording:
        return false

    recorded_positions.clear()
    recorded_positions.append(starting_cell)

    recording_duration = 0.0
    is_recording = true

    recording_started.emit()
    return true


func record_position(cell: Vector2i) -> void:
    if not is_recording:
        return

    if recorded_positions.is_empty():
        recorded_positions.append(cell)
        return

    if recorded_positions[recorded_positions.size() - 1] == cell:
        return

    recorded_positions.append(cell)


func update_recording(delta: float) -> void:
    if not is_recording:
        return

    recording_duration += delta

    if recording_duration >= maximum_recording_duration:
        stop_recording()


func stop_recording() -> void:
    if not is_recording:
        return

    is_recording = false
    recording_finished.emit()


func clear_recording() -> void:
    recorded_positions.clear()
    recording_duration = 0.0
    is_recording = false

    recording_cleared.emit()


func has_recording() -> bool:
    return not recorded_positions.is_empty()


func get_recorded_positions() -> Array[Vector2i]:
    return recorded_positions.duplicate()


func get_recording_length() -> int:
    return recorded_positions.size()
