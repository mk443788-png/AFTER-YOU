
class_name CheckpointSystem
extends Node

signal checkpoint_reached(cell: Vector2i)

var active_checkpoint: Vector2i = Vector2i.ZERO
var has_checkpoint: bool = false


func set_checkpoint(cell: Vector2i) -> void:
    active_checkpoint = cell
    has_checkpoint = true
    checkpoint_reached.emit(cell)


func get_checkpoint(default_cell: Vector2i) -> Vector2i:
    if has_checkpoint:
        return active_checkpoint

    return default_cell


func reset_checkpoint() -> void:
    active_checkpoint = Vector2i.ZERO
    has_checkpoint = false
