
class_name GameManager
extends Node

signal game_paused
signal game_resumed
signal game_over

enum GameState {
    MENU,
    PLAYING,
    PAUSED,
    COMPLETED
}

var current_state: GameState = GameState.MENU


func start_game() -> void:
    current_state = GameState.PLAYING
    get_tree().paused = false


func pause_game() -> void:
    if current_state != GameState.PLAYING:
        return

    current_state = GameState.PAUSED
    get_tree().paused = true
    game_paused.emit()


func resume_game() -> void:
    if current_state != GameState.PAUSED:
        return

    get_tree().paused = false
    current_state = GameState.PLAYING
    game_resumed.emit()


func complete_game() -> void:
    get_tree().paused = false
    current_state = GameState.COMPLETED


func is_playing() -> bool:
    return current_state == GameState.PLAYING
