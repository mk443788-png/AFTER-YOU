
extends Node2D

const GRID_WIDTH: int = 12
const GRID_HEIGHT: int = 10

const FLOOR_COLOR := Color(0.12, 0.16, 0.19, 1.0)
const FLOOR_ALT_COLOR := Color(0.15, 0.19, 0.22, 1.0)
const GRID_LINE_COLOR := Color(0.28, 0.34, 0.37, 0.65)
const EXIT_COLOR := Color(0.20, 0.75, 0.68, 1.0)

var grid: IsometricGrid
var runtime: LevelRuntime
var mobile_controls: MobileControls
var camera_controller: CameraController
var hud: GameHUD

var exit_cell: Vector2i = Vector2i(9, 7)
var level_completed: bool = false


func _ready() -> void:
	_initialize_level()


func _initialize_level() -> void:
	grid = IsometricGrid.new(GRID_WIDTH, GRID_HEIGHT)
	grid.set_origin(
		Vector2(
			get_viewport_rect().size.x / 2.0,
			130.0
		)
	)

	runtime = LevelRuntime.new()
	runtime.name = "LevelRuntime"
	add_child(runtime)

	runtime.character_switched.connect(
		_on_character_switched
	)

	runtime.body_moved.connect(
		_on_body_moved
	)

	runtime.energy_system.energy_changed.connect(
		_on_energy_changed
	)

	_create_camera()
	_create_mobile_controls()
	_create_hud()

	queue_redraw()


func _create_camera() -> void:
	camera_controller = CameraController.new()
	camera_controller.name = "CameraController"
	add_child(camera_controller)

	camera_controller.enabled = true
	camera_controller.set_target(runtime.body)


func _create_mobile_controls() -> void:
	mobile_controls = MobileControls.new()
	mobile_controls.name = "MobileControls"
	add_child(mobile_controls)

	mobile_controls.joystick.direction_changed.connect(
		_on_joystick_direction_changed
	)

	mobile_controls.switch_requested.connect(
		_on_switch_requested
	)

	mobile_controls.loop_requested.connect(
		_on_loop_requested
	)

	mobile_controls.interact_requested.connect(
		_on_interact_requested
	)

	mobile_controls.pause_requested.connect(
		_on_pause_requested
	)


func _create_hud() -> void:
	var hud_layer := CanvasLayer.new()
	hud_layer.name = "HUDLayer"
	add_child(hud_layer)

	hud = GameHUD.new()
	hud.name = "GameHUD"
	hud_layer.add_child(hud)

	hud.set_level_title("THE FIRST LIGHT")
	hud.set_energy(100.0, 100.0)
	hud.set_shadow_mode(false)


func _draw() -> void:
	if grid == null:
		return

	_draw_floor()
	_draw_exit()


func _draw_floor() -> void:
	for x in range(GRID_WIDTH):
		for y in range(GRID_HEIGHT):
			var center := grid.map_to_screen(Vector2i(x, y))

			var points := PackedVector2Array([
				center + Vector2(0, -16),
				center + Vector2(32, 0),
				center + Vector2(0, 16),
				center + Vector2(-32, 0)
			])

			var tile_color: Color = (
				FLOOR_COLOR
				if (x + y) % 2 == 0
				else FLOOR_ALT_COLOR
			)

			draw_colored_polygon(points, tile_color)

			var outline := points.duplicate()
			outline.append(points[0])

			draw_polyline(
				outline,
				GRID_LINE_COLOR,
				1.0
			)


func _draw_exit() -> void:
	var center := grid.map_to_screen(exit_cell)

	var points := PackedVector2Array([
		center + Vector2(0, -13),
		center + Vector2(26, 0),
		center + Vector2(0, 13),
		center + Vector2(-26, 0)
	])

	draw_colored_polygon(points, EXIT_COLOR)


func _on_joystick_direction_changed(direction: Vector2i) -> void:
	if runtime == null or level_completed:
		return

	if direction == Vector2i.ZERO:
		return

	var grid_x: float = float(direction.x + direction.y)
	var grid_y: float = float(direction.y - direction.x)

	var grid_direction := Vector2i.ZERO

	if absf(grid_x) >= absf(grid_y):
		grid_direction.x = 1 if grid_x > 0.0 else -1
	else:
		grid_direction.y = 1 if grid_y > 0.0 else -1

	if grid_direction != Vector2i.ZERO:
		runtime.move_active_character(grid_direction)


func _on_switch_requested() -> void:
	if runtime == null or level_completed:
		return

	runtime.switch_character()


func _on_loop_requested() -> void:
	print("ECHO LOOP: CONNECTION PENDING")


func _on_interact_requested() -> void:
	print("INTERACTION: CONNECTION PENDING")


func _on_pause_requested() -> void:
	print("PAUSE: CONNECTION PENDING")


func _on_character_switched(is_shadow: bool) -> void:
	hud.set_shadow_mode(is_shadow)

	if is_shadow:
		camera_controller.set_target(runtime.shadow)
	else:
		camera_controller.set_target(runtime.body)


func _on_energy_changed(
	current: float,
	maximum: float
) -> void:
	hud.set_energy(current, maximum)


func _on_body_moved(cell: Vector2i) -> void:
	if cell == exit_cell:
		complete_level()


func complete_level() -> void:
	if level_completed:
		return

	level_completed = true
	print("AFTER YOU: THE FIRST LIGHT COMPLETED")


func reset_level() -> void:
	level_completed = false
	runtime.reset_runtime()
	camera_controller.set_target(runtime.body)
	camera_controller.snap_to_target()
	hud.set_energy(100.0, 100.0)
	hud.set_shadow_mode(false)
	queue_redraw()
