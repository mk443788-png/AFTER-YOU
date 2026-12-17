
extends Node2D

const GRID_WIDTH: int = 12
const GRID_HEIGHT: int = 10

const FLOOR_COLOR := Color(0.12, 0.16, 0.19, 1.0)
const FLOOR_ALT_COLOR := Color(0.15, 0.19, 0.22, 1.0)
const GRID_LINE_COLOR := Color(0.28, 0.34, 0.37, 0.65)
const EXIT_COLOR := Color(0.20, 0.75, 0.68, 1.0)

var grid: IsometricGrid
var runtime: LevelRuntime

var exit_cell: Vector2i = Vector2i(9, 7)
var level_completed: bool = false


func _ready() -> void:
	_initialize_level()


func _initialize_level() -> void:
	grid = IsometricGrid.new(
		GRID_WIDTH,
		GRID_HEIGHT
	)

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

	queue_redraw()


func _draw() -> void:
	if grid == null:
		return

	_draw_floor()
	_draw_exit()


func _draw_floor() -> void:
	for x in range(GRID_WIDTH):
		for y in range(GRID_HEIGHT):
			var cell := Vector2i(x, y)
			var center := grid.map_to_screen(cell)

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

			draw_colored_polygon(
				points,
				tile_color
			)

			draw_polyline(
				points + PackedVector2Array([
					points[0]
				]),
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

	draw_colored_polygon(
		points,
		EXIT_COLOR
	)


func _unhandled_input(event: InputEvent) -> void:
	if runtime == null or level_completed:
		return

	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_UP, KEY_W:
				runtime.move_active_character(
					Vector2i(0, -1)
				)

			KEY_DOWN, KEY_S:
				runtime.move_active_character(
					Vector2i(0, 1)
				)

			KEY_LEFT, KEY_A:
				runtime.move_active_character(
					Vector2i(-1, 0)
				)

			KEY_RIGHT, KEY_D:
				runtime.move_active_character(
					Vector2i(1, 0)
				)

			KEY_SPACE:
				runtime.switch_character()

			KEY_R:
				runtime.return_to_body()

			KEY_ESCAPE:
				runtime.reset_runtime()


func _on_character_switched(_is_shadow: bool) -> void:
	queue_redraw()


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
	queue_redraw()
