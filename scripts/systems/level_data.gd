
class_name LevelData
extends Resource

@export var level_id: String = "THE_FIRST_LIGHT"
@export var level_title: String = "THE FIRST LIGHT"
@export var level_description: String = "The beginning of the journey."

@export_range(1, 100) var grid_width: int = 12
@export_range(1, 100) var grid_height: int = 10

@export var starting_cell: Vector2i = Vector2i(2, 2)
@export var exit_cell: Vector2i = Vector2i(9, 7)

@export var uses_echo: bool = false
@export var uses_shadow: bool = false

@export var next_level_path: String = ""
