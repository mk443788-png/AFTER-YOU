
class_name InteractionSystem
extends Node

signal interaction_started(target: Node)
signal interaction_finished(target: Node)
signal interaction_failed

@export_range(1, 5) var interaction_range: int = 1

var current_target: Node = null


func find_interactable(
	origin_cell: Vector2i,
	map: IsometricMap
) -> Node:
	if map == null:
		return null

	var possible_cells: Array[Vector2i] = [
		origin_cell,
		origin_cell + Vector2i(1, 0),
		origin_cell + Vector2i(-1, 0),
		origin_cell + Vector2i(0, 1),
		origin_cell + Vector2i(0, -1)
	]

	for cell in possible_cells:
		if not map.is_valid_cell(cell):
			continue

		var object: Node = map.get_cell_object(cell)

		if object != null and object.has_method("interact"):
			current_target = object
			return object

	current_target = null
	return null


func interact(
	origin_cell: Vector2i,
	map: IsometricMap,
	actor: Node
) -> bool:
	var target: Node = find_interactable(origin_cell, map)

	if target == null:
		interaction_failed.emit()
		return false

	interaction_started.emit(target)

	var result: Variant = target.call("interact", actor)

	if typeof(result) == TYPE_BOOL and not result:
		interaction_failed.emit()
		return false

	interaction_finished.emit(target)
	return true


func clear_target() -> void:
	current_target = null
