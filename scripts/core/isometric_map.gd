
class_name IsometricMap
extends Node2D

@export_range(1, 100) var map_width: int = 12
@export_range(1, 100) var map_height: int = 10

var grid: IsometricGrid
var occupied_cells: Dictionary = {}


func _ready() -> void:
    grid = IsometricGrid.new(map_width, map_height)
    grid.set_origin(Vector2.ZERO)


func get_cell_position(cell: Vector2i) -> Vector2:
    return grid.map_to_screen(cell)


func is_valid_cell(cell: Vector2i) -> bool:
    return grid.is_inside(cell)


func occupy_cell(cell: Vector2i, object: Node) -> bool:
    if not is_valid_cell(cell):
        return false

    if occupied_cells.has(cell):
        return false

    occupied_cells[cell] = object
    return true


func release_cell(cell: Vector2i) -> void:
    occupied_cells.erase(cell)


func is_cell_occupied(cell: Vector2i) -> bool:
    return occupied_cells.has(cell)


func get_cell_object(cell: Vector2i) -> Node:
    if not occupied_cells.has(cell):
        return null

    var object: Node = occupied_cells[cell]

    if not is_instance_valid(object):
        occupied_cells.erase(cell)
        return null

    return object


func get_map_size() -> Vector2i:
    return Vector2i(map_width, map_height)


func clear_occupancy() -> void:
    occupied_cells.clear()
