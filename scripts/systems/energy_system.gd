
class_name ShadowEnergySystem
extends Node

signal energy_changed(current_energy: float, maximum_energy: float)
signal shadow_forced_return

const MAX_ENERGY: float = 100.0
const NORMAL_DRAIN: float = 1.0
const FAST_DRAIN: float = 2.0
const REGENERATION_RATE: float = 5.0
const MINIMUM_DEPLOY_ENERGY: float = 25.0

var current_energy: float = MAX_ENERGY
var shadow_active: bool = false
var shadow_moving: bool = false
var fast_movement: bool = false


func _process(delta: float) -> void:
    if shadow_active:
        if shadow_moving:
            consume_energy(delta)
        return

    regenerate_energy(delta)


func consume_energy(delta: float) -> void:
    var drain_rate: float = FAST_DRAIN if fast_movement else NORMAL_DRAIN

    current_energy = maxf(
        0.0,
        current_energy - drain_rate * delta
    )

    energy_changed.emit(current_energy, MAX_ENERGY)

    if current_energy <= 0.0:
        shadow_active = false
        shadow_moving = false
        fast_movement = false
        shadow_forced_return.emit()


func regenerate_energy(delta: float) -> void:
    if current_energy >= MAX_ENERGY:
        return

    current_energy = minf(
        MAX_ENERGY,
        current_energy + REGENERATION_RATE * delta
    )

    energy_changed.emit(current_energy, MAX_ENERGY)


func can_deploy_shadow() -> bool:
    return (
        not shadow_active
        and current_energy >= MINIMUM_DEPLOY_ENERGY
    )


func deploy_shadow() -> bool:
    if not can_deploy_shadow():
        return false

    shadow_active = true
    shadow_moving = false
    fast_movement = false
    return true


func return_shadow() -> void:
    shadow_active = false
    shadow_moving = false
    fast_movement = false


func set_shadow_moving(moving: bool) -> void:
    if shadow_active:
        shadow_moving = moving


func set_fast_movement(enabled: bool) -> void:
    if shadow_active:
        fast_movement = enabled


func get_energy_ratio() -> float:
    return current_energy / MAX_ENERGY


func reset_energy() -> void:
    current_energy = MAX_ENERGY
    shadow_active = false
    shadow_moving = false
    fast_movement = false
    energy_changed.emit(current_energy, MAX_ENERGY)
