
class_name CameraController
extends Camera2D

@export var follow_speed: float = 5.0
@export var follow_offset: Vector2 = Vector2(0, -20)

var target: Node2D


func set_target(new_target: Node2D) -> void:
	target = new_target


func _process(delta: float) -> void:
	if not is_instance_valid(target):
		return

	var destination: Vector2 = (
		target.global_position + follow_offset
	)

	global_position = global_position.lerp(
		destination,
		1.0 - exp(-follow_speed * delta)
	)


func snap_to_target() -> void:
	if is_instance_valid(target):
		global_position = target.global_position + follow_offset
