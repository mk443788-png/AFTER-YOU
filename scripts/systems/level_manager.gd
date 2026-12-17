
class_name LevelManager
extends Node

signal level_started
signal level_completed
signal level_reset

var current_level_id: String = ""
var is_level_active: bool = false
var is_level_completed: bool = false


func start_level(level_id: String) -> bool:
    if level_id.is_empty():
        return false

    current_level_id = level_id
    is_level_active = true
    is_level_completed = false

    level_started.emit()
    return true


func complete_level() -> void:
    if not is_level_active or is_level_completed:
        return

    is_level_completed = true
    is_level_active = false

    level_completed.emit()


func reset_level() -> void:
    if current_level_id.is_empty():
        return

    is_level_active = true
    is_level_completed = false

    level_reset.emit()


func get_current_level_id() -> String:
    return current_level_id
