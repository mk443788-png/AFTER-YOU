
class_name MobileControls
extends CanvasLayer

signal switch_requested
signal interact_requested
signal loop_requested
signal pause_requested

var joystick: VirtualJoystick

var switch_button: Button
var loop_button: Button
var interact_button: Button
var pause_button: Button


func _ready() -> void:
	_create_joystick()
	_create_action_buttons()


func _create_joystick() -> void:
	joystick = VirtualJoystick.new()
	joystick.name = "VirtualJoystick"
	add_child(joystick)

	joystick.anchor_left = 0.0
	joystick.anchor_top = 1.0
	joystick.anchor_right = 0.0
	joystick.anchor_bottom = 1.0

	joystick.offset_left = 25.0
	joystick.offset_top = -195.0
	joystick.offset_right = 195.0
	joystick.offset_bottom = -25.0

	joystick.custom_minimum_size = Vector2(170, 170)


func _create_action_buttons() -> void:
	pause_button = _create_button(
		"II",
		false,
		Vector2(25, 25),
		Vector2(55, 45)
	)
	pause_button.pressed.connect(
		func(): pause_requested.emit()
	)

	switch_button = _create_button(
		"SWITCH",
		true,
		Vector2(-125, -155),
		Vector2(110, 48)
	)
	switch_button.pressed.connect(
		func(): switch_requested.emit()
	)

	loop_button = _create_button(
		"LOOP",
		true,
		Vector2(-125, -98),
		Vector2(110, 48)
	)
	loop_button.pressed.connect(
		func(): loop_requested.emit()
	)

	interact_button = _create_button(
		"INTERACT",
		true,
		Vector2(-135, -45),
		Vector2(120, 48)
	)
	interact_button.pressed.connect(
		func(): interact_requested.emit()
	)


func _create_button(
	button_text: String,
	attach_right: bool,
	offset: Vector2,
	button_size: Vector2
) -> Button:
	var button := Button.new()

	button.text = button_text
	button.custom_minimum_size = button_size
	button.size = button_size

	button.add_theme_font_size_override(
		"font_size",
		14
	)

	if attach_right:
		button.anchor_left = 1.0
		button.anchor_right = 1.0
		button.anchor_top = 1.0
		button.anchor_bottom = 1.0
	else:
		button.anchor_left = 0.0
		button.anchor_right = 0.0
		button.anchor_top = 0.0
		button.anchor_bottom = 0.0

	button.offset_left = offset.x
	button.offset_top = offset.y
	button.offset_right = offset.x + button_size.x
	button.offset_bottom = offset.y + button_size.y

	add_child(button)

	return button
