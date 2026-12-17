
class_name AfterYouPlayer
extends Node2D

signal moved(new_cell: Vector2i)
signal reached_exit

@export var movement_speed: float = 5.0

var grid: IsometricGrid
var current_cell: Vector2i = Vector2i(2, 2)
var target_cell: Vector2i = Vector2i(2, 2)

var is_moving: bool = false
var movement_progress: float = 0.0


func setup(
    grid_reference: IsometricGrid,
    starting_cell: Vector2i
) -> void:
    grid = grid_reference
    current_cell = starting_cell
    target_cell = starting_cell

    if is_inside_tree():
        global_position = grid.map_to_screen(current_cell)


func _ready() -> void:
    queue_redraw()


func _process(delta: float) -> void:
    if not is_moving or grid == null:
        return

    movement_progress += delta * movement_speed

    var start_position: Vector2 = grid.map_to_screen(current_cell)
    var end_position: Vector2 = grid.map_to_screen(target_cell)

    global_position = start_position.lerp(
        end_position,
        minf(movement_progress, 1.0)
    )

    if movement_progress >= 1.0:
        current_cell = target_cell
        is_moving = false
        movement_progress = 0.0

        moved.emit(current_cell)
        queue_redraw()


func move_to(cell: Vector2i) -> bool:
    if grid == null:
        return false

    if is_moving:
        return false

    if not grid.is_inside(cell):
        return false

    if cell == current_cell:
        return false

    target_cell = cell
    movement_progress = 0.0
    is_moving = true

    return true


func move_direction(direction: Vector2i) -> bool:
    return move_to(current_cell + direction)


func teleport_to(cell: Vector2i) -> bool:
    if grid == null or not grid.is_inside(cell):
        return false

    current_cell = cell
    target_cell = cell
    is_moving = false
    movement_progress = 0.0

    global_position = grid.map_to_screen(cell)
    moved.emit(current_cell)
    queue_redraw()

    return true


func _draw() -> void:
    # Geçici prototip karakter görünümü.
    draw_circle(
        Vector2(0, -18),
        9.0,
        Color(0.88, 0.90, 0.86, 1.0)
    )

    draw_line(
        Vector2(0, -8),
        Vector2(0, 13),
        Color(0.88, 0.90, 0.86, 1.0),
        5.0
    )
