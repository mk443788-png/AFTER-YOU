
class_name ShadowSwitch
extends Node2D

signal switch_activated
signal switch_deactivated

var is_active: bool = false


func interact(actor: Node = null) -> bool:
    if actor == null or not actor is AfterYouShadow:
        return false

    is_active = not is_active

    if is_active:
        switch_activated.emit()
    else:
        switch_deactivated.emit()

    queue_redraw()
    return true


func reset_switch() -> void:
    is_active = false
    switch_deactivated.emit()
    queue_redraw()


func _draw() -> void:
    var switch_color: Color = (
        Color(0.2, 0.9, 0.85, 1.0)
        if is_active
        else Color(0.25, 0.3, 0.35, 1.0)
    )

    draw_circle(Vector2.ZERO, 12.0, switch_color)
