
class_name AnimationController
extends Node

var animation_player: AnimationPlayer
var current_animation: String = ""


func setup(player: AnimationPlayer) -> void:
    animation_player = player


func play_idle() -> void:
    play_animation("idle")


func play_walk() -> void:
    play_animation("walk")


func play_shadow_idle() -> void:
    play_animation("shadow_idle")


func play_shadow_move() -> void:
    play_animation("shadow_move")


func play_animation(animation_name: String) -> void:
    if animation_player == null:
        return

    if not animation_player.has_animation(animation_name):
        return

    if current_animation == animation_name:
        return

    current_animation = animation_name
    animation_player.play(animation_name)


func stop_animation() -> void:
    if animation_player == null:
        return

    animation_player.stop()
    current_animation = ""
