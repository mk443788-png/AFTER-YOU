
class_name AfterYouShadow
extends Node2D

signal moved(new_cell: Vector2i)
signal returned_to_body

@export var movement_speed: float = 6.0

var grid: IsometricGrid

var current_cell: Vector2i = Vector2i.ZERO
var target_cell: Vector2i = Vector2i.ZERO
var body_cell: Vector2i = Vector2i.ZERO

var is_active: bool = false
var is_moving: bool = false
var movement_progress: float = 0.0


func setup(
    grid_reference: IsometricGrid,
    starting_cell: Vector2i
) -> void:
    grid = grid_reference
    body_cell = starting_cell
    current_cell = starting_cell
    target_cell = starting_cell

    if is_inside_tree():
        global_position = grid.map_to_screen(current_cell)


func setup_if_needed() -> bool:
    if grid == null:
        return false

    global_position = grid.map_to_screen(current_cell)
    return true


func activate() -> bool:
    if grid == null or is_active:
        return false

    is_active = true
    visible = true
    queue_redraw()

    return true


func deactivate() -> void:
    is_active = false
    is_moving = false
    movement_progress = 0.0
    queue_redraw()


func _process(delta: float) -> void:
    if not is_active or not is_moving or grid == null:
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


func move_direction(direction: Vector2i) -> bool:
    if not is_active or is_moving or grid == null:
        return false

    var destination: Vector2i = current_cell + direction

    if not grid.is_inside(destination):
        return false

    target_cell = destination
    movement_progress = 0.0
    is_moving = true

    return true


func return_to_body() -> void:
    if not is_active:
        return

    is_moving = false
    movement_progress = 0.0

    current_cell = body_cell
    target_cell = body_cell

    if grid != null:
        global_position = grid.map_to_screen(body_cell)

    is_active = false
    returned_to_body.emit()
    queue_redraw()


func update_body_position(cell: Vector2i) -> void:
    body_cell = cell


func _draw() -> void:
    if not is_active:
        return

    draw_circle(
        Vector2(0, -18),
        11.0,
        Color(0.35, 0.75, 0.78, 0.55)
    )

    draw_circle(
        Vector2(0, -18),
        5.0,
        Color(0.75, 0.95, 0.95, 0.9)
    )
