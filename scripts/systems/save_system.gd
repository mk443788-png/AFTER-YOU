
class_name SaveSystem
extends Node

const SAVE_PATH: String = "user://after_you_save.json"

var save_data: Dictionary = {
    "last_level": "THE_FIRST_LIGHT",
    "completed_levels": [],
    "settings": {}
}


func save_game() -> bool:
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)

    if file == null:
        push_error("Save file could not be opened.")
        return false

    file.store_string(JSON.stringify(save_data, "\t"))
    file.close()

    return true


func load_game() -> bool:
    if not FileAccess.file_exists(SAVE_PATH):
        return false

    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)

    if file == null:
        return false

    var content: String = file.get_as_text()
    file.close()

    var parsed: Variant = JSON.parse_string(content)

    if not parsed is Dictionary:
        return false

    save_data = parsed
    return true


func set_last_level(level_id: String) -> void:
    save_data["last_level"] = level_id


func complete_level(level_id: String) -> void:
    var completed: Array = save_data.get("completed_levels", [])

    if not completed.has(level_id):
        completed.append(level_id)

    save_data["completed_levels"] = completed
    save_game()


func is_level_completed(level_id: String) -> bool:
    var completed: Array = save_data.get("completed_levels", [])
    return completed.has(level_id)


func get_last_level() -> String:
    return str(save_data.get("last_level", "THE_FIRST_LIGHT"))


func reset_save() -> void:
    save_data = {
        "last_level": "THE_FIRST_LIGHT",
        "completed_levels": [],
        "settings": {}
    }

    save_game()
