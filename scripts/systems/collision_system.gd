
class_name CollisionSystem
extends Node

var blocked_cells: Dictionary = {}


func block_cell(cell: Vector2i) -> void:
    blocked_cells[cell] = true


func unblock_cell(cell: Vector2i) -> void:
    blocked_cells.erase(cell)


func is_cell_blocked(cell: Vector2i) -> bool:
    return blocked_cells.has(cell)


func can_move_to(cell: Vector2i, grid: IsometricGrid) -> bool:
    if grid == null:
        return false

    if not grid.is_inside(cell):
        return false

    return not is_cell_blocked(cell)


func clear_all() -> void:
    blocked_cells.clear()


func set_blocked_cells(cells: Array[Vector2i]) -> void:
    blocked_cells.clear()

    for cell in cells:
        block_cell(cell)
