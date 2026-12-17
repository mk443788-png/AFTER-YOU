
class_name LevelRuntime
extends Node2D

signal character_switched(is_shadow: bool)
signal shadow_returned
signal body_moved(cell: Vector2i)

var grid: IsometricGrid

var body: AfterYouPlayer
var shadow: AfterYouShadow

var energy_system: ShadowEnergySystem
var shadow_controller: ShadowController

var collision_system: CollisionSystem
var movement_system: MovementSystem


func _ready() -> void:
	initialize_level()


func initialize_level() -> void:
	grid = IsometricGrid.new(12, 10)

	grid.set_origin(
		Vector2(
			get_viewport_rect().size.x / 2.0,
			130.0
		)
	)

	_create_characters()
	_create_systems()
	_connect_signals()


func _create_characters() -> void:
	body = AfterYouPlayer.new()
	body.name = "BODY"
	add_child(body)

	body.setup(grid, Vector2i(2, 2))

	shadow = AfterYouShadow.new()
	shadow.name = "SHADOW"
	add_child(shadow)

	shadow.setup(grid, Vector2i(2, 2))
	shadow.visible = false


func _create_systems() -> void:
	energy_system = ShadowEnergySystem.new()
	energy_system.name = "EnergySystem"
	add_child(energy_system)

	shadow_controller = ShadowController.new()
	shadow_controller.name = "ShadowController"
	add_child(shadow_controller)

	collision_system = CollisionSystem.new()
	collision_system.name = "CollisionSystem"
	add_child(collision_system)

	movement_system = MovementSystem.new()
	movement_system.name = "MovementSystem"
	add_child(movement_system)

	movement_system.setup(
		grid,
		collision_system
	)

	shadow_controller.setup(
		body,
		shadow,
		energy_system
	)


func _connect_signals() -> void:
	body.moved.connect(_on_body_moved)

	energy_system.energy_changed.connect(
		_on_energy_changed
	)

	energy_system.shadow_forced_return.connect(
		_on_shadow_forced_return
	)

	shadow_controller.control_changed.connect(
		_on_control_changed
	)

	shadow_controller.shadow_returned.connect(
		_on_shadow_returned
	)


func _process(_delta: float) -> void:
	if shadow != null and energy_system != null:
		energy_system.set_shadow_moving(
			shadow.is_moving
		)


func move_active_character(direction: Vector2i) -> bool:
	if movement_system == null or shadow_controller == null:
		return false

	if shadow_controller.is_shadow_controlled():
		return movement_system.move_shadow(
			shadow,
			direction
		)

	return movement_system.move_body(
		body,
		direction
	)


func switch_character() -> bool:
	if shadow_controller == null:
		return false

	return shadow_controller.switch_control()


func return_to_body() -> void:
	if shadow_controller != null:
		shadow_controller.return_to_body()


func _on_body_moved(cell: Vector2i) -> void:
	shadow_controller.update_body_position(cell)
	body_moved.emit(cell)


func _on_energy_changed(
	_current: float,
	_maximum: float
) -> void:
	pass


func _on_shadow_forced_return() -> void:
	if shadow_controller != null:
		shadow_controller.return_to_body()


func _on_control_changed(is_shadow: bool) -> void:
	if shadow != null:
		shadow.visible = is_shadow

	character_switched.emit(is_shadow)


func _on_shadow_returned() -> void:
	if shadow != null:
		shadow.visible = false

	shadow_returned.emit()


func get_active_character() -> Node:
	if shadow_controller != null:
		if shadow_controller.is_shadow_controlled():
			return shadow

	return body


func get_active_cell() -> Vector2i:
	if shadow_controller != null:
		if shadow_controller.is_shadow_controlled():
			return shadow.current_cell

	return body.current_cell


func reset_runtime() -> void:
	if shadow_controller != null:
		shadow_controller.return_to_body()

	if energy_system != null:
		energy_system.reset_energy()

	if body != null:
		body.teleport_to(Vector2i(2, 2))

	if shadow != null:
		shadow.deactivate()

		shadow.current_cell = Vector2i(2, 2)
		shadow.target_cell = Vector2i(2, 2)
		shadow.update_body_position(Vector2i(2, 2))

		if grid != null:
			shadow.global_position = grid.map_to_screen(
				Vector2i(2, 2)
			)

		shadow.visible = false
