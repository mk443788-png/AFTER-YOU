
class_name EnergyGate
extends Node2D

signal gate_opened
signal gate_closed

var is_open: bool = false


func open_gate() -> void:
    if is_open:
        return

    is_open = true
    gate_opened.emit()
    queue_redraw()


func close_gate() -> void:
    if not is_open:
        return

    is_open = false
    gate_closed.emit()
    queue_redraw()


func interact(actor: Node = null) -> bool:
    if is_open:
        close_gate()
    else:
        open_gate()

    return true


func blocks_movement() -> bool:
    return not is_open


func _draw() -> void:
    if is_open:
        return

    draw_rect(
        Rect2(-8, -32, 16, 32),
        Color(0.15, 0.7, 0.8, 0.9)
    )
