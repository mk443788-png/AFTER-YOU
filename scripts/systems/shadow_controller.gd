
class_name ShadowController
extends Node

signal control_changed(is_shadow_controlled: bool)
signal shadow_returned

var body: AfterYouPlayer
var shadow: AfterYouShadow
var energy_system: ShadowEnergySystem

var controlling_shadow: bool = false


func setup(
    body_reference: AfterYouPlayer,
    shadow_reference: AfterYouShadow,
    energy_reference: ShadowEnergySystem
) -> void:
    body = body_reference
    shadow = shadow_reference
    energy_system = energy_reference

    if not energy_system.shadow_forced_return.is_connected(
        _on_energy_depleted
    ):
        energy_system.shadow_forced_return.connect(
            _on_energy_depleted
        )


func switch_control() -> bool:
    if body == null or shadow == null or energy_system == null:
        return false

    if controlling_shadow:
        return_to_body()
        return true

    if not energy_system.can_deploy_shadow():
        return false

    shadow.update_body_position(body.current_cell)

    if not shadow.setup_if_needed():
        return false

    if not energy_system.deploy_shadow():
        return false

    if not shadow.activate():
        energy_system.return_shadow()
        return false

    controlling_shadow = true
    control_changed.emit(true)

    return true


func return_to_body() -> void:
    if not controlling_shadow:
        return

    shadow.return_to_body()
    energy_system.return_shadow()

    controlling_shadow = false

    control_changed.emit(false)
    shadow_returned.emit()


func _on_energy_depleted() -> void:
    if controlling_shadow:
        return_to_body()


func get_active_character() -> Node:
    if controlling_shadow:
        return shadow

    return body


func is_shadow_controlled() -> bool:
    return controlling_shadow


func update_body_position(cell: Vector2i) -> void:
    if shadow != null:
        shadow.update_body_position(cell)
