
class_name LevelExitManager
extends Node

signal exit_unlocked
signal level_exit_accepted

var required_conditions: Dictionary = {}
var completed_conditions: Dictionary = {}
var is_unlocked: bool = false


func add_required_condition(condition_id: String) -> void:
    if condition_id.is_empty():
        return

    required_conditions[condition_id] = true
    completed_conditions[condition_id] = false


func complete_condition(condition_id: String) -> void:
    if not required_conditions.has(condition_id):
        return

    completed_conditions[condition_id] = true
    check_exit_conditions()


func check_exit_conditions() -> bool:
    if required_conditions.is_empty():
        return false

    for condition_id in required_conditions:
        if not completed_conditions.get(condition_id, false):
            return false

    if not is_unlocked:
        is_unlocked = true
        exit_unlocked.emit()

    return true


func request_exit() -> bool:
    if not is_unlocked:
        return false

    level_exit_accepted.emit()
    return true


func reset_exit() -> void:
    is_unlocked = false

    for condition_id in completed_conditions:
        completed_conditions[condition_id] = false
