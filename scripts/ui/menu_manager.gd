
class_name MenuManager
extends Control

signal start_game_requested
signal settings_requested
signal quit_requested

enum MenuState {
    MAIN,
    SETTINGS,
    NONE
}

var current_menu: MenuState = MenuState.MAIN


func show_main_menu() -> void:
    current_menu = MenuState.MAIN
    visible = true


func show_settings() -> void:
    current_menu = MenuState.SETTINGS
    settings_requested.emit()


func start_game() -> void:
    current_menu = MenuState.NONE
    visible = false
    start_game_requested.emit()


func quit_game() -> void:
    quit_requested.emit()
    get_tree().quit()
