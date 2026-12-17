
class_name MobileControls
extends CanvasLayer

signal switch_requested
signal interact_requested
signal loop_requested
signal pause_requested

var joystick: VirtualJoystick


func _ready() -> void:
	_create_joystick()
	_create_action_buttons()


func _create_joystick() -> void:
	joystick = VirtualJoystick.new()
	joystick.name = "VirtualJoystick"

	add_child(joystick)

	joystick.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	joystick.position = Vector2(35, -195)
	joystick.custom_minimum_size = Vector2(170, 170)


func _create_action_buttons() -> void:
	var switch_button := _create_button(
		"SWITCH",
		Vector2(-110, 85),
		Vector2(100, 48)
	)

	switch_button.pressed.connect(
		func(): switch_requested.emit()
	)

	var loop_button := _create_button(
		"LOOP",
		Vector2(-110, 145),
		Vector2(100, 48)
	)

	loop_button.pressed.connect(
		func(): loop_requested.emit()
	)

	var interact_button := _create_button(
		"INTERACT",
		Vector2(-125, -95),
		Vector2(115, 55)
	)

	interact_button.pressed.connect(
		func(): interact_requested.emit()
	)

	var pause_button := _create_button(
		"II",
		Vector2(25, 25),
		Vector2(55, 45)
	)

	pause_button.pressed.connect(
		func(): pause_requested.emit()
	)


func _create_button(
	button_text: String,
	offset: Vector2,
	button_size: Vector2
) -> Button:
	var button := Button.new()

	button.text = button_text
	button.size = button_size
	button.position = offset
	button.add_theme_font_size_override(
		"font_size",
		14
	)

	add_child(button)

	return button
