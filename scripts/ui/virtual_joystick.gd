
class_name VirtualJoystick
extends Control

signal direction_changed(direction: Vector2i)
signal joystick_released

@export var joystick_radius: float = 65.0
@export var dead_zone: float = 0.25
@export var movement_interval: float = 0.18

var is_pressed: bool = false
var current_direction: Vector2i = Vector2i.ZERO
var knob_position: Vector2 = Vector2.ZERO
var movement_timer: float = 0.0


func _ready() -> void:
	custom_minimum_size = Vector2(170, 170)
	mouse_filter = Control.MOUSE_FILTER_STOP
	knob_position = size / 2.0
	queue_redraw()


func _process(delta: float) -> void:
	if not is_pressed or current_direction == Vector2i.ZERO:
		return

	movement_timer -= delta

	if movement_timer <= 0.0:
		direction_changed.emit(current_direction)
		movement_timer = movement_interval


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			is_pressed = true
			movement_timer = 0.0
			_update_joystick(event.position)
		else:
			_release_joystick()

	elif event is InputEventScreenDrag:
		if is_pressed:
			_update_joystick(event.position)

	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				is_pressed = true
				movement_timer = 0.0
				_update_joystick(event.position)
			else:
				_release_joystick()

	elif event is InputEventMouseMotion and is_pressed:
		_update_joystick(event.position)


func _update_joystick(pointer: Vector2) -> void:
	var center: Vector2 = size / 2.0
	var offset: Vector2 = pointer - center

	if offset.length() > joystick_radius:
		offset = offset.normalized() * joystick_radius

	knob_position = center + offset

	var normalized: Vector2 = offset / joystick_radius
	var new_direction := Vector2i.ZERO

	if normalized.length() >= dead_zone:
		new_direction = Vector2i(
			roundi(normalized.x),
			roundi(normalized.y)
		)

	if new_direction != current_direction:
		current_direction = new_direction
		movement_timer = 0.0
		direction_changed.emit(current_direction)

	queue_redraw()


func _release_joystick() -> void:
	is_pressed = false
	current_direction = Vector2i.ZERO
	movement_timer = 0.0
	knob_position = size / 2.0

	direction_changed.emit(Vector2i.ZERO)
	joystick_released.emit()

	queue_redraw()


func _draw() -> void:
	var center: Vector2 = size / 2.0

	draw_circle(
		center,
		joystick_radius,
		Color(0.08, 0.11, 0.14, 0.65)
	)

	draw_arc(
		center,
		joystick_radius,
		0.0,
		TAU,
		64,
		Color(0.45, 0.65, 0.70, 0.8),
		2.0
	)

	draw_circle(
		knob_position,
		27.0,
		Color(0.35, 0.75, 0.78, 0.95)
	)

	draw_arc(
		knob_position,
		27.0,
		0.0,
		TAU,
		48,
		Color(0.75, 0.95, 0.95, 1.0),
		2.0
	)
