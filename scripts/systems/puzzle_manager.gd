
class_name PuzzleManager
extends Node

signal puzzle_completed
signal puzzle_reset

var required_conditions: Dictionary = {}
var completed_conditions: Dictionary = {}
var is_completed: bool = false


func add_condition(condition_id: String) -> void:
    if condition_id.is_empty():
        return

    required_conditions[condition_id] = true
    completed_conditions[condition_id] = false


func complete_condition(condition_id: String) -> void:
    if is_completed:
        return

    if not required_conditions.has(condition_id):
        return

    completed_conditions[condition_id] = true
    check_completion()


func reset_condition(condition_id: String) -> void:
    if not required_conditions.has(condition_id):
        return

    completed_conditions[condition_id] = false
    is_completed = false


func check_completion() -> bool:
    if required_conditions.is_empty():
        return false

    for condition_id in required_conditions:
        if not completed_conditions.get(condition_id, false):
            return false

    is_completed = true
    puzzle_completed.emit()
    return true


func reset_puzzle() -> void:
    for condition_id in completed_conditions:
        completed_conditions[condition_id] = false

    is_completed = false
    puzzle_reset.emit()


func get_completion_ratio() -> float:
    if required_conditions.is_empty():
        return 0.0

    var completed_count: int = 0

    for condition_id in completed_conditions:
        if completed_conditions[condition_id]:
            completed_count += 1

    return float(completed_count) / float(required_conditions.size())
