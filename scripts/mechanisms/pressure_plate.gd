
class_name PressurePlate
extends Node2D

signal plate_activated
signal plate_deactivated

var occupants: Dictionary = {}
var is_active: bool = false


func enter(entity: Node) -> void:
    if entity == null:
        return

    var entity_id: int = entity.get_instance_id()
    occupants[entity_id] = weakref(entity)
    update_state()


func exit(entity: Node) -> void:
    if entity == null:
        return

    occupants.erase(entity.get_instance_id())
    update_state()


func update_state() -> void:
    var previous_state: bool = is_active

    cleanup_occupants()
    is_active = not occupants.is_empty()

    if is_active and not previous_state:
        plate_activated.emit()
    elif not is_active and previous_state:
        plate_deactivated.emit()

    queue_redraw()


func cleanup_occupants() -> void:
    var invalid_ids: Array[int] = []

    for entity_id in occupants:
        var reference: WeakRef = occupants[entity_id]

        if reference.get_ref() == null:
            invalid_ids.append(entity_id)

    for entity_id in invalid_ids:
        occupants.erase(entity_id)


func reset_plate() -> void:
    occupants.clear()
    update_state()


func _draw() -> void:
    var plate_color: Color = (
        Color(0.3, 0.85, 0.75, 1.0)
        if is_active
        else Color(0.25, 0.3, 0.34, 1.0)
    )

    var points := PackedVector2Array([
        Vector2(0, -12),
        Vector2(24, 0),
        Vector2(0, 12),
        Vector2(-24, 0)
    ])

    draw_colored_polygon(points, plate_color)
