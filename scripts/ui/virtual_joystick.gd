
class_name VirtualJoystick
extends Control

signal direction_changed(direction: Vector2i)
signal joystick_released

@export var joystick_radius: float = 70.0
@export var dead_zone: float = 0.25

var touch_index: int = -1
var joystick_direction: Vector2i = Vector2i.ZERO
var knob_position: Vector2 = Vector2.ZERO


func _ready() -> void:
    custom_minimum_size = Vector2(
        joystick_radius * 2.0,
        joystick_radius * 2.0
    )

    knob_position = size / 2.0


func _gui_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed and touch_index == -1:
            touch_index = event.index
            update_joystick(event.position)

        elif not event.pressed and event.index == touch_index:
            release_joystick()

    elif event is InputEventScreenDrag:
        if event.index == touch_index:
            update_joystick(event.position)


func update_joystick(position: Vector2) -> void:
    var center: Vector2 = size / 2.0
    var offset: Vector2 = position - center

    if offset.length() > joystick_radius:
        offset = offset.normalized() * joystick_radius

    knob_position = center + offset

    var normalized: Vector2 = offset / joystick_radius

    var new_direction := Vector2i.ZERO

    if normalized.length() >= dead_zone:
        if absf(normalized.x) > absf(normalized.y):
            new_direction.x = 1 if normalized.x > 0 else -1
        else:
            new_direction.y = 1 if normalized.y > 0 else -1

    if new_direction != joystick_direction:
        joystick_direction = new_direction
        direction_changed.emit(joystick_direction)

    queue_redraw()


func release_joystick() -> void:
    touch_index = -1
    joystick_direction = Vector2i.ZERO
    knob_position = size / 2.0

    joystick_released.emit()
    direction_changed.emit(Vector2i.ZERO)

    queue_redraw()


func _draw() -> void:
    var center: Vector2 = size / 2.0

    draw_circle(
        center,
        joystick_radius,
        Color(0.12, 0.16, 0.2, 0.55)
    )

    draw_circle(
        knob_position,
        joystick_radius * 0.35,
        Color(0.55, 0.75, 0.8, 0.8)
    )
