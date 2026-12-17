
class_name MovementSystem
extends Node

signal movement_started(character: Node, destination: Vector2i)
signal movement_blocked(character: Node, destination: Vector2i)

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

	if body.is_moving:
		return false

	return _move_character(body, direction)


func move_shadow(
	shadow: AfterYouShadow,
	direction: Vector2i
) -> bool:
	if shadow == null or grid == null:
		return false

	if not shadow.is_active or shadow.is_moving:
		return false

	return _move_character(shadow, direction)


func _move_character(
	character: Node,
	direction: Vector2i
) -> bool:
	if direction == Vector2i.ZERO:
		return false

	var destination: Vector2i = (
		character.current_cell + direction
	)

	if not grid.is_inside(destination):
		movement_blocked.emit(character, destination)
		return false

	if collision_system != null:
		if not collision_system.can_move_to(destination):
			movement_blocked.emit(character, destination)
			return false

	var success: bool = false

	if character is AfterYouPlayer:
		success = character.move_to(destination)

	elif character is AfterYouShadow:
		success = character.move_direction(direction)

	if success:
		movement_started.emit(character, destination)

	return success


func can_move_to(cell: Vector2i) -> bool:
	if grid == null or not grid.is_inside(cell):
		return false

	if collision_system == null:
		return true

	return collision_system.can_move_to(cell)
