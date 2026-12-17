
class_name LoopPoint
extends Node2D

signal loop_recording_requested
signal loop_playback_requested

var is_recording: bool = false


func interact(actor: Node = null) -> bool:
    if is_recording:
        is_recording = false
        loop_playback_requested.emit()
    else:
        is_recording = true
        loop_recording_requested.emit()

    queue_redraw()
    return true


func reset_point() -> void:
    is_recording = false
    queue_redraw()


func _draw() -> void:
    var point_color: Color = (
        Color(0.9, 0.65, 0.3, 1.0)
        if is_recording
        else Color(0.35, 0.55, 0.85, 1.0)
    )

    draw_circle(Vector2.ZERO, 14.0, point_color)
    draw_arc(
        Vector2.ZERO,
        20.0,
        0.0,
        TAU,
        32,
        point_color,
        2.0
    )
