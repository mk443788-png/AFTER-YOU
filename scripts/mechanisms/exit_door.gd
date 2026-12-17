
class_name ExitDoor
extends Node2D

signal door_opened
signal door_closed
signal level_exit_requested

var is_open: bool = false
var exit_unlocked: bool = false


func unlock() -> void:
    exit_unlocked = true
    open_door()


func open_door() -> void:
    if not exit_unlocked or is_open:
        return

    is_open = true
    door_opened.emit()
    queue_redraw()


func close_door() -> void:
    if not is_open:
        return

    is_open = false
    door_closed.emit()
    queue_redraw()


func interact(actor: Node = null) -> bool:
    if not is_open:
        return false

    level_exit_requested.emit()
    return true


func _draw() -> void:
    var door_color: Color = (
        Color(0.35, 0.85, 0.7, 1.0)
        if is_open
        else Color(0.3, 0.34, 0.38, 1.0)
    )

    draw_rect(
        Rect2(-14, -28, 28, 28),
        door_color
    )
