
class_name MobileInput
extends Node

signal movement_requested(direction: Vector2i)
signal interact_requested
signal switch_requested
signal loop_requested
signal pause_requested


func request_move(direction: Vector2i) -> void:
    if direction == Vector2i.ZERO:
        return

    movement_requested.emit(direction)


func request_interact() -> void:
    interact_requested.emit()


func request_switch() -> void:
    switch_requested.emit()


func request_loop() -> void:
    loop_requested.emit()


func request_pause() -> void:
    pause_requested.emit()
