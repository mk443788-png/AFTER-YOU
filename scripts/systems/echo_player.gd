
class_name EchoPlayer
extends Node2D

signal playback_started
signal playback_finished
signal position_changed(cell: Vector2i)

@export var playback_speed: float = 5.0

var grid: IsometricGrid
var recorded_positions: Array[Vector2i] = []

var current_index: int = 0
var is_playing: bool = false
var movement_progress: float = 0.0

var current_cell: Vector2i = Vector2i.ZERO


func setup(grid_reference: IsometricGrid) -> void:
    grid = grid_reference


func load_recording(positions: Array[Vector2i]) -> bool:
    if positions.is_empty():
        return false

    recorded_positions = positions.duplicate()
    current_index = 0
    current_cell = recorded_positions[0]

    if grid != null:
        global_position = grid.map_to_screen(current_cell)

    movement_progress = 0.0
    is_playing = false

    queue_redraw()
    return true


func start_playback() -> bool:
    if grid == null or recorded_positions.size() < 2:
        return false

    if is_playing:
        return false

    current_index = 0
    current_cell = recorded_positions[0]
    movement_progress = 0.0

    global_position = grid.map_to_screen(current_cell)

    is_playing = true
    playback_started.emit()

    return true


func _process(delta: float) -> void:
    if not is_playing or grid == null:
        return

    if current_index >= recorded_positions.size() - 1:
        finish_playback()
        return

    movement_progress += delta * playback_speed

    var start_cell: Vector2i = recorded_positions[current_index]
    var end_cell: Vector2i = recorded_positions[current_index + 1]

    var start_position: Vector2 = grid.map_to_screen(start_cell)
    var end_position: Vector2 = grid.map_to_screen(end_cell)

    global_position = start_position.lerp(
        end_position,
        minf(movement_progress, 1.0)
    )

    if movement_progress >= 1.0:
        current_index += 1
        current_cell = end_cell
        movement_progress = 0.0

        position_changed.emit(current_cell)
        queue_redraw()


func finish_playback() -> void:
    is_playing = false
    movement_progress = 0.0

    if not recorded_positions.is_empty():
        current_cell = recorded_positions[
            recorded_positions.size() - 1
        ]

        global_position = grid.map_to_screen(current_cell)

    playback_finished.emit()
    queue_redraw()


func stop_playback() -> void:
    if not is_playing:
        return

    is_playing = false
    movement_progress = 0.0
    playback_finished.emit()


func reset_playback() -> void:
    is_playing = false
    current_index = 0
    movement_progress = 0.0

    if not recorded_positions.is_empty():
        current_cell = recorded_positions[0]

        if grid != null:
            global_position = grid.map_to_screen(current_cell)

    queue_redraw()


func _draw() -> void:
    draw_circle(
        Vector2(0, -18),
        10.0,
        Color(0.35, 0.65, 0.95, 0.35)
    )

    draw_circle(
        Vector2(0, -18),
        4.0,
        Color(0.65, 0.85, 1.0, 0.85)
    )
