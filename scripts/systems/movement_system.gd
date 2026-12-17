
class_name MovementSystem
extends Node

var grid: IsometricGrid
var collision_system: CollisionSystem


func setup(
    grid_reference: IsometricGrid,
    collision_reference: CollisionSystem
) -> void:
    grid = grid_reference
    collision_system = collision_reference


func move_body(
    body: AfterYouPlayer,
    direction: Vector2i
) -> bool:
    if body == null or grid == null:
        return false

    var destination: Vector2i = body.current_cell + direction

    if not can_move(destination):
        return false

    return body.move_to(destination)


func move_shadow(
    shadow: AfterYouShadow,
    direction: Vector2i
) -> bool:
    if shadow == null or grid == null:
        return false

    if not shadow.is_active:
        return false

    var destination: Vector2i = shadow.current_cell + direction

    if not can_move(destination):
        return false

    return shadow.move_direction(direction)


func can_move(cell: Vector2i) -> bool:
    if collision_system == null:
        return grid != null and grid.is_inside(cell)

    return collision_system.can_move_to(cell, grid)
