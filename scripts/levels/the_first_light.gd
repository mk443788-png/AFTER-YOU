
extends Node2D

const GRID_WIDTH: int = 12
const GRID_HEIGHT: int = 10

const TILE_WIDTH: float = 64.0
const TILE_HEIGHT: float = 32.0

const FLOOR_COLOR: Color = Color(0.12, 0.16, 0.19, 1.0)
const GRID_COLOR: Color = Color(0.30, 0.36, 0.39, 0.65)
const EXIT_COLOR: Color = Color(0.55, 0.82, 0.75, 1.0)

var grid: IsometricGrid
var player_cell: Vector2i = Vector2i(2, 2)
var exit_cell: Vector2i = Vector2i(9, 7)

var level_completed: bool = false


func _ready() -> void:
    grid = IsometricGrid.new(GRID_WIDTH, GRID_HEIGHT)

    grid.set_origin(
        Vector2(
            get_viewport_rect().size.x / 2.0,
            130.0
        )
    )

    queue_redraw()


func _draw() -> void:
    draw_floor()
    draw_exit()
    draw_player()


func draw_floor() -> void:
    for x in range(GRID_WIDTH):
        for y in range(GRID_HEIGHT):
            var cell := Vector2i(x, y)
            var center: Vector2 = grid.map_to_screen(cell)

            var points := PackedVector2Array([
                center + Vector2(0, -TILE_HEIGHT / 2.0),
                center + Vector2(TILE_WIDTH / 2.0, 0),
                center + Vector2(0, TILE_HEIGHT / 2.0),
                center + Vector2(-TILE_WIDTH / 2.0, 0)
            ])

            draw_colored_polygon(points, FLOOR_COLOR)
            draw_polyline(
                PackedVector2Array([
                    points[0],
                    points[1],
                    points[2],
                    points[3],
                    points[0]
                ]),
                GRID_COLOR,
                1.0
            )


func draw_exit() -> void:
    var center: Vector2 = grid.map_to_screen(exit_cell)

    var points := PackedVector2Array([
        center + Vector2(0, -12),
        center + Vector2(20, 0),
        center + Vector2(0, 12),
        center + Vector2(-20, 0)
    ])

    draw_colored_polygon(points, EXIT_COLOR)


func draw_player() -> void:
    var center: Vector2 = grid.map_to_screen(player_cell)

    draw_circle(
        center + Vector2(0, -18),
        9.0,
        Color(0.86, 0.88, 0.84, 1.0)
    )

    draw_line(
        center + Vector2(0, -8),
        center + Vector2(0, 13),
        Color(0.86, 0.88, 0.84, 1.0),
        5.0
    )


func move_player(direction: Vector2i) -> void:
    if level_completed:
        return

    var target_cell: Vector2i = player_cell + direction

    if not grid.is_inside(target_cell):
        return

    player_cell = target_cell

    if player_cell == exit_cell:
        complete_level()

    queue_redraw()


func complete_level() -> void:
    level_completed = true
    print("THE FIRST LIGHT - LEVEL COMPLETED")


func reset_level() -> void:
    player_cell = Vector2i(2, 2)
    level_completed = false
    queue_redraw()
