
class_name EnergyNode
extends Node2D

signal node_activated
signal node_deactivated

@export var activation_requires_shadow: bool = true
@export var one_time_activation: bool = false

var is_active: bool = false


func interact(actor: Node = null) -> bool:
    if activation_requires_shadow:
        if actor == null or not actor is AfterYouShadow:
            return false

    if one_time_activation and is_active:
        return false

    is_active = not is_active

    if is_active:
        node_activated.emit()
    else:
        node_deactivated.emit()

    queue_redraw()
    return true


func activate() -> void:
    if is_active:
        return

    is_active = true
    node_activated.emit()
    queue_redraw()


func deactivate() -> void:
    if not is_active:
        return

    is_active = false
    node_deactivated.emit()
    queue_redraw()


func _draw() -> void:
    var node_color: Color = (
        Color(0.25, 0.85, 0.9, 1.0)
        if is_active
        else Color(0.2, 0.35, 0.4, 1.0)
    )

    draw_circle(Vector2.ZERO, 14.0, node_color)
    draw_circle(Vector2.ZERO, 6.0, Color(0.8, 1.0, 1.0, 0.9))
