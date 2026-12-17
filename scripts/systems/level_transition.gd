
class_name LevelTransition
extends Node

signal transition_started
signal transition_finished

var is_transitioning: bool = false


func change_level(scene_path: String) -> bool:
    if is_transitioning or scene_path.is_empty():
        return false

    if not ResourceLoader.exists(scene_path):
        push_error("Level scene not found: " + scene_path)
        return false

    is_transitioning = true
    transition_started.emit()

    var result: Error = get_tree().change_scene_to_file(scene_path)

    if result != OK:
        is_transitioning = false
        push_error("Level transition failed.")
        return false

    is_transitioning = false
    transition_finished.emit()

    return true
