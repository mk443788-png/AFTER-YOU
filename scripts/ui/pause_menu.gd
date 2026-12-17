
class_name PauseMenu
extends Control

signal resume_requested
signal restart_requested
signal main_menu_requested

var is_open: bool = false


func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
    visible = false


func open_menu() -> void:
    is_open = true
    visible = true
    get_tree().paused = true


func close_menu() -> void:
    is_open = false
    visible = false
    get_tree().paused = false
    resume_requested.emit()


func resume_game() -> void:
    close_menu()


func restart_level() -> void:
    get_tree().paused = false
    restart_requested.emit()


func return_to_main_menu() -> void:
    get_tree().paused = false
    main_menu_requested.emit()
