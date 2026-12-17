
class_name LevelRegistry
extends Node

const LEVELS: Dictionary = {
    "THE_FIRST_LIGHT": {
        "title": "THE FIRST LIGHT",
        "scene": "res://scenes/the_first_light.tscn",
        "world": "THE AWAKENING",
        "order": 1
    }
}

func get_level(level_id: String) -> Dictionary:
    return LEVELS.get(level_id, {}).duplicate(true)


func get_level_scene(level_id: String) -> String:
    var data: Dictionary = get_level(level_id)
    return str(data.get("scene", ""))


func level_exists(level_id: String) -> bool:
    return LEVELS.has(level_id)


func get_level_count() -> int:
    return LEVELS.size()


func get_level_ids() -> Array[String]:
    var result: Array[String] = []

    for level_id in LEVELS:
        result.append(str(level_id))

    return result
