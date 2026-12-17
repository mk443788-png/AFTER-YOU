
class_name SettingsManager
extends Node

signal settings_changed

const DEFAULT_SETTINGS: Dictionary = {
    "master_volume": 1.0,
    "music_volume": 0.8,
    "sfx_volume": 1.0,
    "screen_shake": true,
    "show_fps": false,
    "language": "en"
}

var settings: Dictionary = {}


func _ready() -> void:
    settings = DEFAULT_SETTINGS.duplicate(true)
    load_settings()


func set_setting(key: String, value: Variant) -> void:
    if not DEFAULT_SETTINGS.has(key):
        return

    settings[key] = value
    apply_setting(key, value)
    settings_changed.emit()


func get_setting(key: String) -> Variant:
    return settings.get(
        key,
        DEFAULT_SETTINGS.get(key)
    )


func apply_setting(key: String, value: Variant) -> void:
    match key:
        "master_volume":
            AudioServer.set_bus_volume_linear(
                AudioServer.get_bus_index("Master"),
                clampf(float(value), 0.0, 1.0)
            )

        "music_volume", "sfx_volume":
            pass

        "screen_shake", "show_fps", "language":
            pass


func save_settings() -> bool:
    var file := FileAccess.open(
        "user://after_you_settings.json",
        FileAccess.WRITE
    )

    if file == null:
        return false

    file.store_string(JSON.stringify(settings, "\t"))
    file.close()

    return true


func load_settings() -> void:
    var path: String = "user://after_you_settings.json"

    if not FileAccess.file_exists(path):
        return

    var file := FileAccess.open(path, FileAccess.READ)

    if file == null:
        return

    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()

    if not parsed is Dictionary:
        return

    for key in DEFAULT_SETTINGS:
        if parsed.has(key):
            settings[key] = parsed[key]

    for key in settings:
        apply_setting(key, settings[key])


func reset_settings() -> void:
    settings = DEFAULT_SETTINGS.duplicate(true)

    for key in settings:
        apply_setting(key, settings[key])

    save_settings()
    settings_changed.emit()
